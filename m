From: "philboe" <266730+philboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grafana-loki: split executables into per-binary outputs
Date: Wed, 03 Jun 2026 19:20:40 +0000
Message-ID: <527700.patch.a471c7990f3b@nixpkgs.nixlore.dev>
In-Reply-To: <527700@nixpkgs.nixlore.dev>
References: <527700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527700/commits/a471c7990f3b0ca470af033ff87a00bb5aec65cb
X-GitHub-Login: philboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move logcli, lokitool and loki-canary into their own outputs
keeping the loki server in $out.
---
 pkgs/by-name/gr/grafana-loki/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index c712c39e49eb..900ac38b7aed 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -22,13 +22,25 @@ buildGoModule (finalAttrs: {
   vendorHash = null;
 
   subPackages = [
-    # TODO split every executable into its own package
     "cmd/loki"
     "cmd/loki-canary"
     "cmd/logcli"
     "cmd/lokitool"
   ];
 
+  outputs = [
+    "out"
+    "logcli"
+    "lokitool"
+    "canary"
+  ];
+
+  postInstall = ''
+    moveToOutput bin/logcli "$logcli"
+    moveToOutput bin/lokitool "$lokitool"
+    moveToOutput bin/loki-canary "$canary"
+  '';
+
   passthru = {
     tests = {
       inherit (nixosTests) loki;
