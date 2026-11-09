From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.riot: remove broken
Date: Mon, 09 Nov 2026 17:09:30 +0000
Message-ID: <585585.patch.3405279dc1da@nixpkgs.nixlore.dev>
In-Reply-To: <585585@nixpkgs.nixlore.dev>
References: <585585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585585/commits/3405279dc1da9be3b2d29a5c72396de34ff2da55
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/riot/default.nix            | 53 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 55 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/riot/default.nix

diff --git a/pkgs/development/ocaml-modules/riot/default.nix b/pkgs/development/ocaml-modules/riot/default.nix
deleted file mode 100644
index b09a25b2e14d..000000000000
--- a/pkgs/development/ocaml-modules/riot/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchurl,
-  fetchpatch,
-  mirage-crypto-rng,
-  mtime,
-  gluon,
-  randomconv,
-  rio,
-  telemetry,
-  tls,
-}:
-
-buildDunePackage (finalAttrs: {
-  pname = "riot";
-  version = "0.0.8";
-
-  minimalOCamlVersion = "5.1";
-
-  src = fetchurl {
-    url = "https://github.com/leostera/riot/releases/download/${finalAttrs.version}/riot-${finalAttrs.version}.tbz";
-    hash = "sha256-SsiDz53b9bMIT9Q3IwDdB3WKy98WSd9fiieU41qZpeE=";
-  };
-
-  # Compatibility with tls 0.17.5
-  patches = fetchpatch {
-    url = "https://github.com/riot-ml/riot/commit/bbbf0efce6dc84afba84e84cc231ce7ef2dcaa91.patch";
-    hash = "sha256-qsPuEpur5DohOGezSTpOyBq9WxnY9OS6+w2Ls0tZkT8=";
-    includes = [ "riot/lib/ssl.ml" ];
-  };
-
-  propagatedBuildInputs = [
-    gluon
-    mirage-crypto-rng
-    mtime
-    randomconv
-    rio
-    telemetry
-    tls
-  ];
-
-  doCheck = false; # fails on sandbox
-
-  meta = {
-    description = "Actor-model multi-core scheduler for OCaml 5";
-    homepage = "https://github.com/leostera/riot";
-    changelog = "https://github.com/leostera/riot/blob/${finalAttrs.version}/CHANGES.md";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    broken = true; # Not compatible with mirage-crypto ≥ 1.0
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 2e1272d1d8f1..a5cb126c6e60 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2001,8 +2001,6 @@ let
 
         rio = callPackage ../development/ocaml-modules/rio { };
 
-        riot = callPackage ../development/ocaml-modules/riot { };
-
         rock = callPackage ../development/ocaml-modules/rock { };
 
         rope = callPackage ../development/ocaml-modules/rope { };
