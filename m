From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turses: drop
Date: Fri, 09 Oct 2026 01:13:20 +0000
Message-ID: <571942.patch.c8dd70ae14e7@nixpkgs.nixlore.dev>
In-Reply-To: <571942@nixpkgs.nixlore.dev>
References: <571942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571942/commits/c8dd70ae14e7a4e43e6e5fd2f1a0578cc7a35ca5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turses/package.nix | 106 -----------------------------
 pkgs/top-level/aliases.nix         |   1 +
 2 files changed, 1 insertion(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/tu/turses/package.nix

diff --git a/pkgs/by-name/tu/turses/package.nix b/pkgs/by-name/tu/turses/package.nix
deleted file mode 100644
index 7c04dae2c0c2..000000000000
--- a/pkgs/by-name/tu/turses/package.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  fetchpatch,
-  fetchFromGitHub,
-  fetchPypi,
-  python3,
-}:
-
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = self: super: {
-
-      # Support for later tweepy releases is missing
-      # https://github.com/louipc/turses/issues/12
-      tweepy = super.tweepy.overridePythonAttrs (oldAttrs: rec {
-        version = "3.10.0";
-
-        src = fetchFromGitHub {
-          owner = "tweepy";
-          repo = "tweepy";
-          tag = "v${version}";
-          hash = "sha256-3BbQeCaAhlz9h5GnhficNubJHu4kTpnCDM4oKzlti0w=";
-        };
-        dependencies =
-          oldAttrs.dependencies
-          ++ [
-            super.six
-          ]
-          ++ super.requests.optional-dependencies.socks;
-        doCheck = false;
-      });
-    };
-  };
-in
-with py.pkgs;
-
-buildPythonPackage rec {
-  pname = "turses";
-  version = "0.3.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-RqYVQdGs0TOFYaGYswEQgbkfEYQVwIsRFETNskaFs5Y=";
-  };
-
-  pythonRelaxDeps = [
-    "urwid"
-    "future"
-    "tweepy"
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/test_config.py \
-      --replace-fail "config.generate_config_file.assert_called_once()" "assert config.generate_config_file.call_count == 1"
-    substituteInPlace tests/test_meta.py \
-      --replace-fail "self.observer.update.assert_called_once()" "assert self.observer.update.call_count == 1"
-  '';
-
-  build-system = with py.pkgs; [ setuptools ];
-
-  dependencies = with py.pkgs; [
-    urwid
-    tweepy
-    future
-  ];
-
-  nativeCheckInputs = with py.pkgs; [
-    mock
-    pytest
-    coverage
-    tox
-  ];
-
-  env.LC_ALL = "en_US.UTF-8";
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/louipc/turses/commit/be0961b51f502d49fd9e2e5253ac130e543a31c7.patch";
-      sha256 = "17s1n0275mcj03vkf3n39dmc09niwv4y7ssrfk7k3vqx22kppzg3";
-    })
-    # python 3.7+ support
-    (fetchpatch {
-      url = "https://github.com/booxter/turses/commit/e6e285eae50fc3d2042a476185fe60daef1e758e.patch";
-      sha256 = "0g2zsrny955viwgs2l6gpiiz8m67b5sgdcxkjmfimfvvih5sg79f";
-    })
-  ];
-
-  checkPhase = ''
-    TMP_TURSES=`echo turses-$RANDOM`
-    mkdir $TMP_TURSES
-    PYTHONPATH=tests:$PYTHONPATH HOME=$TMP_TURSES py.test tests/
-    rm -rf $TMP_TURSES
-  '';
-
-  meta = {
-    description = "Twitter client for the console";
-    homepage = "https://github.com/louipc/turses";
-    changelog = "https://github.com/louipc/turses/blob/v${version}/HISTORY.rst";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "turses";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1d272a3d725b..354b4bcd1754 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2639,6 +2639,7 @@ mapAliases {
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
   ttf_bitstream_vera = throw "'ttf_bitstream_vera' has been renamed to 'ttf-bitstream-vera'"; # Added 2026-09-29
+  turses = throw "'turses' has been removed because it was archived upstream on 2025-01-11"; # Added 2026-10-08
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
   typescript-go = throw "'typescript-go' has been renamed to/replaced by 'typescript'"; # Added 2026-09-08
