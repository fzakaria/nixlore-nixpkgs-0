From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piper-phonemize: fix build with GCC 16
Date: Mon, 09 Nov 2026 12:28:05 +0000
Message-ID: <585423.patch.45618c669f9f@nixpkgs.nixlore.dev>
In-Reply-To: <585423@nixpkgs.nixlore.dev>
References: <585423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585423/commits/45618c669f9f584c1bbaae8056095b255d77ced4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper-phonemize/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/piper-phonemize/package.nix b/pkgs/by-name/pi/piper-phonemize/package.nix
index 686071ccaa52..f4e739ce5e42 100644
--- a/pkgs/by-name/pi/piper-phonemize/package.nix
+++ b/pkgs/by-name/pi/piper-phonemize/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pj1DZUhy3XWGn+wNtxKKDWET9gsfofEB0NZ+EEQz9q0=";
   };
 
+  postPatch = ''
+    # GCC 16 deletes ostream << char32_t
+    substituteInPlace src/test.cpp \
+      --replace-fail "std::cerr << phoneme << " "std::cerr << static_cast<uint32_t>(phoneme) << "
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
