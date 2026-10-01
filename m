From: "temidaradev" <temidaradev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kopuz: 0.9.0 -> 0.10.0
Date: Thu, 01 Oct 2026 20:38:51 +0000
Message-ID: <569167.patch.cfd3812e10c2@nixpkgs.nixlore.dev>
In-Reply-To: <569167@nixpkgs.nixlore.dev>
References: <569167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569167/commits/cfd3812e10c2911c2e99ca4bc06836f3b8070a55
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64ee01bd9a8aa7b52508504cb9fd10a7302356da)
---
 pkgs/by-name/ko/kopuz/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index 834a93e53ff5..346c15987121 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -6,6 +6,7 @@
   cmake,
   git,
   openssl,
+  cacert,
   tailwindcss_4,
   dioxus-cli,
   yt-dlp,
@@ -44,18 +45,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "kopuz";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "Kopuz-org";
     repo = "kopuz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3cPRxaUIbxXRQqGXRf9rVLP97eVGnz/D24O8WGDJcA=";
+    hash = "sha256-6Un2U9pfUfEHyx7x2zx7hRrAkqd/PbODCOZyb4EcC9o=";
   };
 
-  cargoHash = "sha256-69FjH+cXaqsviDUlAGnkPrvxKVq0w3LXDwgEraoaEGA=";
+  cargoHash = "sha256-so8Q2Xx5XRQBB7RvD3muciPIUryW75AN5L98EnXJLMY=";
 
-  env.RUSTY_V8_ARCHIVE = librustyV8;
+  env = {
+    RUSTY_V8_ARCHIVE = librustyV8;
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
 
   nativeBuildInputs = [
     pkg-config
