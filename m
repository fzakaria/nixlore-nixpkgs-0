From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] yarn-berry-fetcher: 1.3.1 -> 1.3.2
Date: Wed, 25 Nov 2026 10:08:36 +0000
Message-ID: <592968.patch.af8810359c69@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/af8810359c690ba03a20b208b67f12a2d0b67f8f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 1.3.1:

 - Use correct package name in `yarn-berry-fetcher missing-hashes`
   https://cyberchaos.dev/yuka/yarn-berry-fetcher/-/merge_requests/29
 - Use the default rustls for reqwest to fix MacOS sandbox builds
   https://cyberchaos.dev/yuka/yarn-berry-fetcher/-/merge_requests/30

(cherry picked from commit d303c11163065e89bc232dab450cb3e3c6949055)
---
 .../ya/yarn-berry/fetcher/yarn-berry-fetcher.nix     | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index 33e1a0a468a4..0926395faf9f 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -13,26 +13,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-berry-${toString berryVersion}-fetcher";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitLab {
     domain = "cyberchaos.dev";
     owner = "yuka";
     repo = "yarn-berry-fetcher";
     tag = finalAttrs.version;
-    hash = "sha256-4dT01SgTPwo9Vw7WIKtdRVP5+dd45YsTPOuf3V6SJg8=";
+    hash = "sha256-oOlwhDLrjBMKuDnM4CVqXUi5kEDLs/fz5ktjsDVzPUQ=";
   };
 
   cargoHash = "sha256-l8zTzr2y8i2ENb8iadIBz59YLmNwfDZcrbUqIUibFqg=";
 
-  # See https://github.com/NixOS/nixpkgs/issues/415328
-  # Remove reqwest's "native-tls" feature and use the default "rustls" backend.
-  # On macOS with sandbox = true, fails with errSSLBadCert (-9808 / "bad certificate format")
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail ', features = ["native-tls"]' ""
-  '';
-
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;
 
