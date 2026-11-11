From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] yarn-berry-fetcher: fix macOS sandbox builds
Date: Wed, 11 Nov 2026 09:15:20 +0000
Message-ID: <586630.patch.947b00e3d77f@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/947b00e3d77fbe8716703fd59caf001b7c48fbfe
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash high)
(cherry picked from commit e4adf11a32b237be779e3051b6865af5cfbf2efe)
---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index dc24e4e18552..33e1a0a468a4 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -25,6 +25,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-l8zTzr2y8i2ENb8iadIBz59YLmNwfDZcrbUqIUibFqg=";
 
+  # See https://github.com/NixOS/nixpkgs/issues/415328
+  # Remove reqwest's "native-tls" feature and use the default "rustls" backend.
+  # On macOS with sandbox = true, fails with errSSLBadCert (-9808 / "bad certificate format")
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail ', features = ["native-tls"]' ""
+  '';
+
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;
 
