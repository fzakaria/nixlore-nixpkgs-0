From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: Drop TLS patch
Date: Thu, 11 Sep 2025 18:41:38 +0000
Message-ID: <442132.patch.02727928ecf7@nixpkgs.nixlore.dev>
In-Reply-To: <442132@nixpkgs.nixlore.dev>
References: <442132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442132/commits/02727928ecf79a3fefaf93de6a126d9069e30654
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/ghc9_6/default.nix |  6 --
 .../packages/ghc9_6/tls-compatibility.patch   | 81 -------------------
 2 files changed, 87 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch

diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
index 589dc26ad349..14e6af7a25fb 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
@@ -27,12 +27,6 @@ pkgs.haskell.packages.ghc96.override {
               --prefix PATH ':' ${lib.makeBinPath [ nodejs ]}
           '';
 
-          patches = [
-            # Fix TLS compatibility issues with package.elm-lang.org
-            # see: https://github.com/elm/compiler/pull/2325
-            ./tls-compatibility.patch
-          ];
-
           description = "Delightful language for reliable webapps";
           homepage = "https://elm-lang.org/";
           license = lib.licenses.bsd3;
diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch b/pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch
deleted file mode 100644
index ae8b3281a1ea..000000000000
--- a/pkgs/development/compilers/elm/packages/ghc9_6/tls-compatibility.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From c8ca5e14650a77446a6577eb356ddd09c3928bac Mon Sep 17 00:00:00 2001
-From: Ben Millwood <thebenmachine+git@gmail.com>
-Date: Tue, 17 Jun 2025 16:39:07 +0100
-Subject: [PATCH] Fix TLS connection to package.elm-lang.org
-
-It seems like the server hosting https://package.elm-lang.org has an old
-enough SSL library that it doesn't support EMS. Reconfigure the https
-client so that it will still connect in this case.
----
- builder/src/Http.hs | 21 +++++++++++++++++++--
- elm.cabal           |  3 +++
- 2 files changed, 22 insertions(+), 2 deletions(-)
-
-diff --git a/builder/src/Http.hs b/builder/src/Http.hs
-index 6105263fa..fd8b87bba 100644
---- a/builder/src/Http.hs
-+++ b/builder/src/Http.hs
-@@ -29,15 +29,19 @@ import qualified Data.Binary as Binary
- import qualified Data.Binary.Get as Binary
- import qualified Data.ByteString.Builder as B
- import qualified Data.ByteString.Char8 as BS
-+import Data.Default (def)
- import qualified Data.Digest.Pure.SHA as SHA
- import qualified Data.String as String
-+import qualified Network.Connection as NC
- import Network.HTTP (urlEncodeVars)
- import Network.HTTP.Client
--import Network.HTTP.Client.TLS (tlsManagerSettings)
-+import Network.HTTP.Client.TLS (mkManagerSettings)
- import Network.HTTP.Types.Header (Header, hAccept, hAcceptEncoding, hUserAgent)
- import Network.HTTP.Types.Method (Method, methodGet, methodPost)
- import qualified Network.HTTP.Client as Multi (RequestBody(RequestBodyLBS))
- import qualified Network.HTTP.Client.MultipartFormData as Multi
-+import qualified Network.TLS as TLS
-+import Network.TLS.Extra.Cipher (ciphersuite_default)
- 
- import qualified Json.Encode as Encode
- import qualified Elm.Version as V
-@@ -49,7 +53,20 @@ import qualified Elm.Version as V
- 
- getManager :: IO Manager
- getManager =
--  newManager tlsManagerSettings
-+  newManager (mkManagerSettings dontRequireEMS Nothing)
-+  where
-+    -- See https://github.com/NixOS/nixpkgs/pull/414495
-+    dontRequireEMS =
-+      NC.TLSSettingsSimple
-+        { NC.settingDisableCertificateValidation = False
-+        , NC.settingDisableSession = False
-+        , NC.settingUseServerName = False
-+        , NC.settingClientSupported =
-+            def
-+              { TLS.supportedCiphers = ciphersuite_default
-+              , TLS.supportedExtendedMainSecret = TLS.AllowEMS
-+              }
-+        }
- 
- 
- 
-diff --git a/elm.cabal b/elm.cabal
-index 144fada90..0bd1eb5dc 100644
---- a/elm.cabal
-+++ b/elm.cabal
-@@ -206,6 +206,8 @@ Executable elm
-         binary,
-         bytestring,
-         containers,
-+        crypton-connection,
-+        data-default,
-         directory,
-         edit-distance,
-         file-embed,
-@@ -229,6 +231,7 @@ Executable elm
-         snap-server,
-         template-haskell,
-         time,
-+        tls,
-         unordered-containers,
-         utf8-string,
-         vector,
