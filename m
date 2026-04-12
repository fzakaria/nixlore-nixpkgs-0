From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pacemaker: add versionCheckHook
Date: Sun, 12 Apr 2026 19:45:34 +0000
Message-ID: <509354.patch.6c5cff998a32@nixpkgs.nixlore.dev>
In-Reply-To: <509354@nixpkgs.nixlore.dev>
References: <509354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509354/commits/6c5cff998a322bee516ac0336e9d0f2fb21d84d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacemaker/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index bc670ea43265..f3122636fdad 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -21,6 +21,7 @@
   pkg-config,
   python3,
   nixosTests,
+  versionCheckHook,
 
   # Pacemaker is compiled twice, once with forOCF = true to extract its
   # OCF definitions for use in the ocf-resource-agents derivation, then
@@ -100,6 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/nix
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = [ "${placeholder "out"}/sbin/pacemakerd" ];
+  versionCheckProgramArg = "--version";
+
   passthru.tests = {
     inherit (nixosTests) pacemaker;
   };
