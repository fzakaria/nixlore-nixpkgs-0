From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Thu, 02 Apr 2026 19:24:10 +0000
Message-ID: <504509.c4180003162@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4180003162
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try whether the following patch is enough? Or do failures also happen outside of Tests.Old?

```diff
diff --git a/test/test-pandoc.hs b/test/test-pandoc.hs
index d310b932f..52c39180d 100644
--- a/test/test-pandoc.hs
+++ b/test/test-pandoc.hs
@@ -10,6 +10,7 @@ import Text.Pandoc.Error (handleError)
 import Text.Pandoc.Scripting (noEngine)
 import GHC.IO.Encoding
 import Test.Tasty
+import Test.Tasty.Runners (NumThreads (..))
 import qualified Tests.Command
 import qualified Tests.Old
 import qualified Tests.Readers.Creole
@@ -58,7 +59,7 @@ import Text.Pandoc.Shared (inDirectory)
 tests :: FilePath -> TestTree
 tests pandocPath = testGroup "pandoc tests"
         [ Tests.Command.tests
-        , testGroup "Old" (Tests.Old.tests pandocPath)
+        , localOption (NumThreads 1) (testGroup "Old"  (Tests.Old.tests pandocPath))
         , testGroup "Shared" Tests.Shared.tests
         , testGroup "MediaBag" Tests.MediaBag.tests
         , testGroup "Writers"
```
