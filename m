From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.threads: add workaround for flaky test
Date: Wed, 03 Dec 2025 15:49:00 +0000
Message-ID: <467518.patch.f0ba8d8d7711@nixpkgs.nixlore.dev>
In-Reply-To: <467518@nixpkgs.nixlore.dev>
References: <467518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467518/commits/f0ba8d8d7711ff8ef60f4f3e529c18a435d5e92d
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix           |  3 +++
 .../patches/threads-flaky-test.patch                | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/threads-flaky-test.patch

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 24d363c906f0..2921711e97c9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2129,4 +2129,7 @@ builtins.intersectAttrs super {
   cpython = doJailbreak super.cpython;
 
   botan-bindings = super.botan-bindings.override { botan = pkgs.botan3; };
+
+  # Workaround for flaky test: https://github.com/basvandijk/threads/issues/10
+  threads = appendPatch ./patches/threads-flaky-test.patch super.threads;
 }
diff --git a/pkgs/development/haskell-modules/patches/threads-flaky-test.patch b/pkgs/development/haskell-modules/patches/threads-flaky-test.patch
new file mode 100644
index 000000000000..afbdf0dc4c76
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/threads-flaky-test.patch
@@ -0,0 +1,13 @@
+diff --git a/test/test.hs b/test/test.hs
+index 0251552..dc799a7 100644
+--- a/test/test.hs
++++ b/test/test.hs
+@@ -214,7 +214,7 @@ wrap :: (ThreadGroup -> Fork a) -> (Fork a -> IO b) -> IO b
+ wrap doFork test = ThreadGroup.new >>= test . doFork
+ 
+ test_group_single_wait :: (ThreadGroup -> Fork ()) -> Assertion
+-test_group_single_wait doFork = assert $ fmap isJustTrue $ timeout (10 * a_moment) $ do
++test_group_single_wait doFork = assert $ fmap isJustTrue $ timeout (100 * a_moment) $ do
+   tg <- ThreadGroup.new
+   r <- newIORef False
+   _ <- doFork tg $ do
