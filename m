From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add option to define worker processes
Date: Thu, 15 Oct 2026 12:53:02 +0000
Message-ID: <574444.patch.fadcd3f7eff4@nixpkgs.nixlore.dev>
In-Reply-To: <574444@nixpkgs.nixlore.dev>
References: <574444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574444/commits/fadcd3f7eff47545826112f1dae8bf001a5dffe1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md    |  2 ++
 nixos/modules/services/web-servers/nginx/default.nix | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ba0ca252488e..c1f25bf68ce1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -344,6 +344,8 @@
 
 - `services.sickbeard` has been removed because all remaining compatible forks were removed from Nixpkgs due to security concerns. See [#560697](https://github.com/NixOS/nixpkgs/issues/560697) for details.
 
+- `services.nginx` has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`.
+
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
 - `services.pdfding` has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7a0773e38514..8f3c33cbcd08 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -195,6 +195,8 @@ let
         error_log ${cfg.logError};
         daemon off;
 
+        worker_processes ${cfg.workerProcesses};
+
         # load_module is a main-context directive that must precede events{}/http{}.
         ${optionalString (
           (cfg.package.dynamicModules or [ ]) != [ ]
@@ -720,6 +722,14 @@ in
         '';
       };
 
+      workerProcesses = mkOption {
+        type = types.either types.ints.positive (types.enum [ "auto" ]);
+        default = "auto";
+        description = ''
+          Defines the number of worker processes.
+        '';
+      };
+
       defaultListen = mkOption {
         type =
           with types;
