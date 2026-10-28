From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflare-warp: add logLevel option
Date: Wed, 28 Oct 2026 17:59:51 +0000
Message-ID: <580166.patch.5a19abf32596@nixpkgs.nixlore.dev>
In-Reply-To: <580166@nixpkgs.nixlore.dev>
References: <580166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580166/commits/5a19abf32596b5130d30438613c3960ca969ac25
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- warp-svc logs all levels at journal priority 'info'. It can't be
  filtered with LogLevelMax=.
- Continuation lines and stderr (panics included) have no level prefix
  and are always kept.
- warp-svc emits ANSI colors even when stdout is not a TTY; NO_COLOR=1
  disables them.
---
 .../services/networking/cloudflare-warp.nix   | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
index 0d7a1a987b51..1e96b4bde306 100644
--- a/nixos/modules/services/networking/cloudflare-warp.nix
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -6,6 +6,15 @@
 }:
 let
   cfg = config.services.cloudflare-warp;
+
+  logFilterPattern = "~^[0-9-]+T[0-9:.]+Z +(${
+    {
+      info = "TRACE|DEBUG";
+      warn = "TRACE|DEBUG|INFO";
+      error = "TRACE|DEBUG|INFO|WARN";
+    }
+    .${cfg.logLevel}
+  })";
 in
 {
   options.services.cloudflare-warp = {
@@ -34,6 +43,22 @@ in
     openFirewall = lib.mkEnableOption "opening UDP ports in the firewall" // {
       default = true;
     };
+
+    logLevel = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.enum [
+          "info"
+          "warn"
+          "error"
+        ]
+      );
+      default = null;
+      example = "warn";
+      description = ''
+        Minimum level of warp-svc events to keep in the journal, or `null` to
+        keep all of them.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -79,7 +104,12 @@ in
           AmbientCapabilities = caps;
           Restart = "always";
           RestartSec = 5;
-          Environment = [ "RUST_BACKTRACE=full" ];
+          Environment = [
+            "RUST_BACKTRACE=full"
+            # Keep ANSI color codes out of the journal.
+            "NO_COLOR=1"
+          ];
+          LogFilterPatterns = lib.mkIf (cfg.logLevel != null) logFilterPattern;
           WorkingDirectory = cfg.rootDir;
 
           # See the systemd.exec docs for the canonicalized paths, the service
