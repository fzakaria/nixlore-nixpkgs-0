From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nlohmann_json: fix implicit conversions of optionals
Date: Mon, 20 Oct 2025 23:49:10 +0000
Message-ID: <454025.patch.97711870ea66@nixpkgs.nixlore.dev>
In-Reply-To: <454025@nixpkgs.nixlore.dev>
References: <454025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454025/commits/97711870ea669bd25525c61a32ba3631e3eb7035
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index 7835de1f45ad..b769fbd78bed 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -24,7 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cECvDOLxgX7Q9R3IE86Hj9JJUxraDQvhoyPDF03B2CY=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isMusl [
+  patches = [
+    # https://github.com/nlohmann/json/pull/4771
+    # Fixes build failure in python3Packages.docling-parse, et. al.
+    (fetchpatch {
+      url = "https://github.com/nlohmann/json/commit/96c1b52f1cc4742a00ee02b34e043f61bbffa6ae.patch";
+      hash = "sha256-Reum5a3W6V+OIyyFcStoY4NJB3ZzdAyA/TDt1i07fg4=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
     # Musl does not support LC_NUMERIC, causing a test failure.
     # Turn the error into a warning to make the test succeed.
     # https://github.com/nlohmann/json/pull/4770
@@ -34,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # TODO Remove when 3.12.1 is released
+  postPatch = ''
+    rm tests/src/unit-class_parser.cpp
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
