From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs.ssh: add enable option (default true)
Date: Tue, 23 Jun 2026 22:41:19 +0000
Message-ID: <534758.patch.f209b0a024eb@nixpkgs.nixlore.dev>
In-Reply-To: <534758@nixpkgs.nixlore.dev>
References: <534758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534758/commits/f209b0a024eba78b2de3cefb01607a67d3bde45a
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/programs/ssh.nix                    | 6 +++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..db44ef48736d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -47,3 +47,5 @@
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
+
+- The system-wide OpenSSH client and configuration can now be disabled via [`programs.ssh.enable`](#opt-programs.ssh.enable). It defaults to `true`, preserving the previous always-on behaviour.
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 8fa7fc473066..1509e88519bc 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -77,6 +77,10 @@ in
 
     programs.ssh = {
 
+      enable = lib.mkEnableOption "the system-wide OpenSSH client and configuration" // {
+        default = true;
+      };
+
       enableAskPassword = lib.mkOption {
         type = lib.types.bool;
         default = config.services.xserver.enable;
@@ -416,7 +420,7 @@ in
 
   };
 
-  config = {
+  config = lib.mkIf cfg.enable {
 
     programs.ssh.setXAuthLocation = lib.mkDefault (
       config.services.xserver.enable
