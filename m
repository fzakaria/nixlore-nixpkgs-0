From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.minttea: remove broken
Date: Mon, 09 Nov 2026 17:09:29 +0000
Message-ID: <585585.patch.be85a8f9ec0a@nixpkgs.nixlore.dev>
In-Reply-To: <585585@nixpkgs.nixlore.dev>
References: <585585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585585/commits/be85a8f9ec0a208fefeb2338a9d805e4d74f934d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/minttea/default.nix         | 32 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/minttea/default.nix

diff --git a/pkgs/development/ocaml-modules/minttea/default.nix b/pkgs/development/ocaml-modules/minttea/default.nix
deleted file mode 100644
index 0d6bf937993d..000000000000
--- a/pkgs/development/ocaml-modules/minttea/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchurl,
-  riot,
-  tty,
-}:
-
-buildDunePackage (finalAttrs: {
-  pname = "minttea";
-  version = "0.0.3";
-
-  minimalOCamlVersion = "5.1";
-
-  src = fetchurl {
-    url = "https://github.com/leostera/minttea/releases/download/${finalAttrs.version}/minttea-${finalAttrs.version}.tbz";
-    hash = "sha256-WEaJVCCvsmKcF8+yzovljt8dGWaIv4UmAr74jq6Vo9M=";
-  };
-
-  propagatedBuildInputs = [
-    riot
-    tty
-  ];
-
-  meta = {
-    description = "Fun, functional, and stateful way to build terminal apps in OCaml heavily inspired by Go's BubbleTea";
-    homepage = "https://github.com/leostera/minttea";
-    changelog = "https://github.com/leostera/minttea/blob/${finalAttrs.version}/CHANGES.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sixstring982 ];
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 726ed5d703be..2e1272d1d8f1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1308,8 +1308,6 @@ let
 
         minisat = callPackage ../development/ocaml-modules/minisat { };
 
-        minttea = callPackage ../development/ocaml-modules/minttea { };
-
         miou = callPackage ../development/ocaml-modules/miou { };
 
         mirage = callPackage ../development/ocaml-modules/mirage { };
