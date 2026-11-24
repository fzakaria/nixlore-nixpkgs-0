From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pam: enable checks
Date: Tue, 24 Nov 2026 14:29:02 +0000
Message-ID: <592590.patch.e2ba1d094ab7@nixpkgs.nixlore.dev>
In-Reply-To: <592590@nixpkgs.nixlore.dev>
References: <592590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592590/commits/e2ba1d094ab74434ecb2935821e53ab63e535a07
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index d660c4b17d2b..65bd963083f4 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -130,9 +130,27 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     moveToOutput sbin/pam_namespace_helper $scripts
     moveToOutput etc/security/namespace.init $scripts
+    mkdir -p $out/etc/pam.d
   '';
 
-  doCheck = false; # fails
+  doInstallCheck = true;
+
+  preInstallCheck = ''
+    touch $out/etc/pam.d/{dummy,other}
+  '';
+
+  # hack: pam tests try to read $vendordir/pam.d/{other,dummy} and fail if those don't exist
+  # to make this work, we run the tests in installCheckPhase when $vendordir/pam.d exists
+  # we also create and remove the required files for testing
+  installCheckPhase = ''
+    runHook preInstallCheck
+    mesonCheckPhase
+    runHook postInstallCheck
+  '';
+
+  postInstallCheck = ''
+    rm $out/etc/pam.d/{dummy,other}
+  '';
 
   outputChecks.out.disallowedRequisites = [
     bash
