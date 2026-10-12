From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencloud: 7.5.0 -> 8.1.0
Date: Mon, 12 Oct 2026 07:02:18 +0000
Message-ID: <573083.patch.20d9e116a704@nixpkgs.nixlore.dev>
In-Reply-To: <573083@nixpkgs.nixlore.dev>
References: <573083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573083/commits/20d9e116a704dbdc7cc2bcf89cc2bea71c0ed08e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/generic.nix |  4 +++-
 pkgs/by-name/op/opencloud/package.nix | 10 +++++-----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
index b69442b723e5..8f645f9bf6e3 100644
--- a/pkgs/by-name/op/opencloud/generic.nix
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -15,6 +15,7 @@
   fetchFromGitHub,
   ncurses,
   gettext,
+  gowrap,
   pigeon,
   protoc-go-inject-tag,
   libxcrypt,
@@ -206,7 +207,7 @@ buildGoModule (finalAttrs: {
   # wants testcontainers and docker, and we don't have a good way to skip tests
   # based on package name and not test name
   preCheck = ''
-    rm services/search/pkg/opensearch/*_test.go
+    rm -f services/search/pkg/{opensearch,parity}/*_test.go
   '';
 
   # The activitylog tests start a local NATS server.
@@ -218,6 +219,7 @@ buildGoModule (finalAttrs: {
     VERSION = finalAttrs.version;
     # avoids weird test failure
     AUTOMEMLIMIT = "off";
+    GOWRAP = lib.getExe gowrap;
   };
 
   excludedPackages = [ "tests/*" ];
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 340cf30ff6db..d72f9f52a3fb 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,10 +1,10 @@
 import ./generic.nix {
-  version = "7.5.0";
+  version = "8.1.0";
   production = false;
-  hash = "sha256-OMQuNfm9xqXaDexuoDRvvSEoEb7hXEMF7ynRU3CawbI=";
-  webVersion = "7.4.0";
-  webHash = "sha256-idoR5R97k5ZfYBh7vboXzg2CdbVX5TBPrpL6s1k9qPA=";
-  webPnpmDepsHash = "sha256-h2QNq51GE8qnLsvPhDobzT/8am0jzbW6Mx6tnungY/k=";
+  hash = "sha256-Y7S26FWP+QkOdbuwu32xOgpAoupIoOnCu3KtzNjKev0=";
+  webVersion = "8.1.0";
+  webHash = "sha256-AiRxobjUk38IqCoSzoijMbLPzQGdSFeRCTIkKGfcR90=";
+  webPnpmDepsHash = "sha256-z+uy+Ys0wflLNtUqbfETfkztOmkN72cAptBPOytdMXg=";
   idpWebPnpmDepsHash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
   nixUpdateExtraArgs = [
     "--override-filename"
