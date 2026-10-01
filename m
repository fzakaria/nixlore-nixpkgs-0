From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: enable strictDeps
Date: Thu, 01 Oct 2026 11:12:00 +0000
Message-ID: <568987.patch.1523698d551b@nixpkgs.nixlore.dev>
In-Reply-To: <568987@nixpkgs.nixlore.dev>
References: <568987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568987/commits/1523698d551b49207ceb8c5dc7f820b6d87aab8b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s2/s2n-tls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 259446f94053..bd68a6273ca5 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
     "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
