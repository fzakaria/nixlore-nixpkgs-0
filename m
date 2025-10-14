From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] evil-winrm: fix libgssapi issue related to kerberos
Date: Tue, 14 Oct 2025 18:36:08 +0000
Message-ID: <452021.patch.a118341fb182@nixpkgs.nixlore.dev>
In-Reply-To: <452021@nixpkgs.nixlore.dev>
References: <452021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452021/commits/a118341fb1826870872895c6938c2cb0bed13321
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index aa0c97c89253..6fce8efa0ecc 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -6,6 +6,7 @@
   bundlerEnv,
   bundlerUpdateScript,
   writeText,
+  krb5,
   sslLegacyProvider ? false,
 }:
 let
@@ -57,7 +58,9 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = lib.optionalString sslLegacyProvider ''
-    wrapProgram $out/bin/evil-winrm --prefix OPENSSL_CONF : "${openssl_conf}"
+    wrapProgram $out/bin/evil-winrm \
+      --prefix OPENSSL_CONF : "${openssl_conf}" \
+      --prefix LD_LIBRARY_PATH : ${krb5.lib}/lib
   '';
 
   passthru.updateScript = bundlerUpdateScript "evil-winrm";
