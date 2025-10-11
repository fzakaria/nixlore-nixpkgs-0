From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nlohmann_json: add char8_t patch
Date: Sat, 11 Oct 2025 00:42:05 +0000
Message-ID: <450853.patch.10ab50d9d0c5@nixpkgs.nixlore.dev>
In-Reply-To: <450853@nixpkgs.nixlore.dev>
References: <450853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450853/commits/10ab50d9d0c5938876be6bea9771c0188922329a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index 23b36c48cffd..d32c7366011b 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Fix missing char8_t support
+    # https://github.com/nlohmann/json/pull/4736
+    (fetchpatch {
+      name = "fix-char8_t.patch";
+      url = "https://github.com/nlohmann/json/commit/756ca22ec5b0d89b5d107b4c30891d1293650c87.patch?full_index=1";
+      hash = "sha256-OK8FIXClj5paZNiEvPwJWr5PxyVYtJ3zkRlcZoe8d20=";
+    })
     # Musl does not support LC_NUMERIC, causing a test failure.
     # Turn the error into a warning to make the test succeed.
     # https://github.com/nlohmann/json/pull/4770
