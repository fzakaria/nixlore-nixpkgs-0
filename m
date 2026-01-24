From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! cargo-maintained: init at 0.3.0
Date: Sat, 24 Jan 2026 10:08:59 +0000
Message-ID: <483312.patch.d8821037e6e2@nixpkgs.nixlore.dev>
In-Reply-To: <483312@nixpkgs.nixlore.dev>
References: <483312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483312/commits/d8821037e6e23a41df6da4022becea2b8e02528f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-maintained/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-maintained/package.nix b/pkgs/by-name/ca/cargo-maintained/package.nix
index 6dac2beb583e..70a2d5b3a54b 100644
--- a/pkgs/by-name/ca/cargo-maintained/package.nix
+++ b/pkgs/by-name/ca/cargo-maintained/package.nix
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sha256 = "sha256-YKwQjeJf4vZQO6r8ngG0faxVAmxmlKmMhsA9nbdtsbg=";
   };
 
+  cargoHash = "sha256-BJ0Mky86kf+KDiPh2HuLsaY/ixxUL96P0mcywC7/iCc=";
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -25,7 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  cargoHash = "sha256-BJ0Mky86kf+KDiPh2HuLsaY/ixxUL96P0mcywC7/iCc=";
+  # requires directories that are not present in nix builds
+  doCheck = false;
 
   meta = {
     description = "tool to check crates are up to date";
