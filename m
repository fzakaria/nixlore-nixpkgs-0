From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] min: drop
Date: Mon, 15 Jun 2026 06:21:38 +0000
Message-ID: <531896.patch.f7c8efc098be@nixpkgs.nixlore.dev>
In-Reply-To: <531896@nixpkgs.nixlore.dev>
References: <531896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531896/commits/f7c8efc098bef9e5153ef15a6e2f6c8e112557d8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mi/min/lock.json   | 52 ---------------------------------
 pkgs/by-name/mi/min/package.nix | 44 ----------------------------
 pkgs/top-level/aliases.nix      |  1 +
 3 files changed, 1 insertion(+), 96 deletions(-)
 delete mode 100644 pkgs/by-name/mi/min/lock.json
 delete mode 100644 pkgs/by-name/mi/min/package.nix

diff --git a/pkgs/by-name/mi/min/lock.json b/pkgs/by-name/mi/min/lock.json
deleted file mode 100644
index c207506bc299..000000000000
--- a/pkgs/by-name/mi/min/lock.json
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  "depends": [
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/6aph9sfwcws7pd2725fwjnibdfrv7qmw-source",
-      "rev": "f8f6bd34bfa3fe12c64b919059ad856a96efcba0",
-      "sha256": "11m1rb6rzk70kvskppf97ddzgf5fnh9crjziqc6hib0jgsm5d615",
-      "url": "https://github.com/nim-lang/checksums/archive/f8f6bd34bfa3fe12c64b919059ad856a96efcba0.tar.gz",
-      "ref": "v0.2.1",
-      "packages": [
-        "checksums"
-      ],
-      "srcDir": "src"
-    },
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/9iz31kiizzg76vpcc5jq53rf0wzjvbh8-source",
-      "rev": "21c8e279e257b0bc2a063b34e2304ea3aade21ec",
-      "sha256": "05g7w61ql9kgrmnpm64y94lkiwj36i551c387gc71lz3dpllcn6q",
-      "url": "https://github.com/guzba/zippy/archive/21c8e279e257b0bc2a063b34e2304ea3aade21ec.tar.gz",
-      "ref": "0.5.14",
-      "packages": [
-        "zippy"
-      ],
-      "srcDir": "src"
-    },
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/mys0888vyyd12h0qhzg709jk9jb6rmxa-source",
-      "rev": "83e2866422788a1db1906734de056b410a49d047",
-      "sha256": "0g1mcpfx42wnv2sg551gbgfralp7bf9fv83l2inbv2bhb063fx0z",
-      "url": "https://github.com/GULPF/nimquery/archive/83e2866422788a1db1906734de056b410a49d047.tar.gz",
-      "ref": "v2.0.1",
-      "packages": [
-        "nimquery"
-      ],
-      "srcDir": ""
-    },
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/bn7iv51yqbqi0h8z1r9v2vmpqnz46yfr-source",
-      "rev": "c138b34bf3c5198c26ecfad5e251fa5d56e5ad48",
-      "sha256": "0wwfhjhwpmanjv4vv9yl0a0mami9x8qzzb5nialcfp9iasbwiqgj",
-      "url": "https://github.com/h3rald/minline/archive/c138b34bf3c5198c26ecfad5e251fa5d56e5ad48.tar.gz",
-      "ref": "v0.1.2",
-      "packages": [
-        "minline"
-      ],
-      "srcDir": "."
-    }
-  ]
-}
diff --git a/pkgs/by-name/mi/min/package.nix b/pkgs/by-name/mi/min/package.nix
deleted file mode 100644
index b5761848813a..000000000000
--- a/pkgs/by-name/mi/min/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildNimPackage,
-  fetchFromGitHub,
-  openssl,
-  pcre,
-}:
-
-buildNimPackage (finalAttrs: {
-  pname = "min";
-  version = "0.45.0";
-
-  src = fetchFromGitHub {
-    owner = "h3rald";
-    repo = "min";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Uw03aSFn3EV3H2SkYoYzM5S/WLhEmLV8s3mRF3oT8ro=";
-  };
-
-  lockFile = ./lock.json;
-
-  buildInputs = [
-    openssl
-    pcre
-  ];
-
-  prePatch = ''
-    # remove vendorabilities
-    find . -name '*.a' -delete
-    find minpkg/lib -name '*.nim' \
-      -exec sed 's|{\.passL:.*\.}|discard|g' -i {} \;
-  '';
-
-  env.NIX_LDFLAGS = toString [ "-lpcre" ];
-
-  meta = {
-    description = "Functional, concatenative programming language with a minimalist syntax";
-    homepage = "https://min-lang.org/";
-    changelog = "https://github.com/h3rald/min/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.mit;
-    mainProgram = "min";
-  };
-
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 230ccf27e967..c35d4fc0d8f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1768,6 +1768,7 @@ mapAliases {
   migra = throw "migra has been removed because it has transitively been marked as broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
   mihomo-party = throw "'mihomo-party' has been removed due to upstream license violation"; # Added 2025-08-20
   mime-types = throw "'mime-types' has been renamed to/replaced by 'mailcap'"; # Converted to throw 2025-10-27
+  min = throw "'min' has been removed as it depends on pcre, which is deprecated"; # Added 2026-10-19
   mindforger = throw "'mindforger' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-15
   minecraft = throw "'minecraft' has been removed because the package was broken. Consider using 'prismlauncher' instead"; # Added 2025-09-06
   minetest = throw "'minetest' has been renamed to/replaced by 'luanti'"; # Converted to throw 2025-10-27
