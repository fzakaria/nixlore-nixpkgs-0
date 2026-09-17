From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] git: do not allow impure scripts to be executable
Date: Thu, 17 Sep 2026 10:09:13 +0000
Message-ID: <564161.patch.f3be5d299212@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/f3be5d299212d7b505e9f41e2ce6ff9093b90d3c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 380e45075e2c..49819f79fe6a 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -491,6 +491,18 @@ stdenv.mkDerivation (finalAttrs: {
     unset flagsArray
   '';
 
+  preFixup =
+    lib.optionalString (!perlSupport) ''
+      # We have impure perl shebangs if we don't support perl,
+      # don't allow them to be executable to avoid surprises.
+      grep --files-with-matches --dereference-recursive -e '^#!.*perl$' $out | xargs chmod a-x
+    ''
+    + lib.optionalString (!pythonSupport) ''
+      # We have impure python shebangs if we don't support python,
+      # don't allow them to be executable to avoid surprises.
+      grep --files-with-matches --dereference-recursive -e '^#!.*python$' $out | xargs chmod a-x
+    '';
+
   ## InstallCheck
 
   doCheck = false;
