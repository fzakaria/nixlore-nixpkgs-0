From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Tue, 01 Sep 2026 18:17:30 +0000
Message-ID: <552508.r5081499429@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#pullrequestreview-5081499429
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add and use `cacert` as a build input, since upstream added a test that uses HTTPS

If this is only for the test, shouldn't it be in `checkInputs` instead? I had the same thing happen in https://github.com/NixOS/nixpkgs/pull/550565

I tested with this diff locally:
```diff
diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
index afb8e998a9bb..1c45f559d4a1 100644
--- a/pkgs/by-name/bu/bulletty/package.nix
+++ b/pkgs/by-name/bu/bulletty/package.nix
@@ -28,15 +28,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-fOuUBp5ij0ZqcRhhEIl3pAinsheIHF9VW9Uw3RB4pCI=";

   nativeBuildInputs = [
-    cacert
     pkg-config
   ];

   buildInputs = [ openssl ];

+  checkInputs = [ cacert ];
+
   env.OPENSSL_NO_VENDOR = true;
-  # reqwest loads CA roots when constructing a client
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

   # Upstream test binds a localhost TCP listener
   __darwinAllowLocalNetworking = true;
```
