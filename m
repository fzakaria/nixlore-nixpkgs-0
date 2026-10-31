From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openttd: enable tests
Date: Sat, 31 Oct 2026 03:58:20 +0000
Message-ID: <581254.patch.035c856db099@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/035c856db0993ced734988e3cf765fbe8ce291c7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index f2f70d74dd74..8884eba9b598 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -41,6 +41,7 @@ let
     pname = "openttd-tools";
     buildInputs = [ ];
     cmakeFlags = oldAttrs.cmakeFlags or [ ] ++ [ (lib.cmakeBool "OPTION_TOOLS_ONLY" true) ];
+    doCheck = false;
     installPhase = ''
       install -Dm555 src/strgen/strgen -t $out/bin
       install -Dm555 src/settingsgen/settingsgen -t $out/bin
@@ -112,6 +113,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withFluidSynth fluidsynth;
 
+  doCheck = true;
+  # regression tests need a graphics set
+  preCheck = ''
+    ln -s ${openttd-opengfx}/* baseset
+  '';
+  postCheck = ''
+    rm baseset/opengfx-*
+  '';
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
