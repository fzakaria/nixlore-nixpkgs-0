From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: support extraInstallCommands with generic-extlinux-compatible
Date: Tue, 12 Aug 2025 16:00:56 +0000
Message-ID: <433128.patch.55cd5738b0a2@nixpkgs.nixlore.dev>
In-Reply-To: <433128@nixpkgs.nixlore.dev>
References: <433128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433128/commits/55cd5738b0a22cc108d0c28ee9beef8c74e7c3ae
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../loader/generic-extlinux-compatible/default.nix   | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 41c4ba88996e..0efde048cff5 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -88,6 +88,15 @@ in
           });
       };
 
+      extraInstallCommands = mkOption {
+        default = "";
+        type = types.lines;
+        description = ''
+          Additional shell commands inserted in the bootloader installer
+          script after generating menu entries.
+        '';
+      };
+
       populateCmd = mkOption {
         type = types.str;
         readOnly = true;
@@ -116,6 +125,9 @@ in
         + flip concatMapStrings cfg.mirroredBoots (args: ''
           ${builder} ${builderArgs} -d '${args.path}' -c "$@"
         '')
+        + ''
+          ${cfg.extraInstallCommands}
+        ''
       );
     in
     mkIf cfg.enable {
