From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] drbd: add versionCheckHook
Date: Sun, 12 Apr 2026 19:54:42 +0000
Message-ID: <509355.patch.33dad69b0118@nixpkgs.nixlore.dev>
In-Reply-To: <509355@nixpkgs.nixlore.dev>
References: <509355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509355/commits/33dad69b011831972719e1f18088efec40b1c78d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/drbd/utils.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
index 623ffe0fa5f8..6f365c9e3a59 100644
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ b/pkgs/os-specific/linux/drbd/utils.nix
@@ -16,6 +16,7 @@
   keyutils,
   udevCheckHook,
   gettext,
+  versionCheckHook,
 
   # drbd-utils are compiled twice, once with forOCF = true to extract
   # its OCF definitions for use in the ocf-resource-agents derivation,
@@ -115,6 +116,9 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = [ "${placeholder "out"}/bin/drbdadm" ];
+  versionCheckProgramArg = "--version";
 
   passthru.tests.drbd = nixosTests.drbd;
 
