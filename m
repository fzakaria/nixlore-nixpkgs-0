From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/55] kopuz: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:53 +0000
Message-ID: <582104.patch.e246b606df7c@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/e246b606df7c486efd94f5f3476a4228b1e0063d
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopuz/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index 94076e523df5..b346d6ec443c 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -56,10 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-lu1PaWf02D0dK+IV+fIzIKNr8ORfkSHFnRhnPdXaueI=";
 
-  env = {
-    RUSTY_V8_ARCHIVE = librustyV8;
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
+  env.RUSTY_V8_ARCHIVE = librustyV8;
 
   nativeBuildInputs = [
     pkg-config
@@ -67,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tailwindcss_4
     dioxus-cli
     git
+    cacert
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
