From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apko: 0.29.3 -> 0.29.7
Date: Thu, 17 Jul 2025 08:01:48 +0000
Message-ID: <426026.patch.f92d733391e5@nixpkgs.nixlore.dev>
In-Reply-To: <426026@nixpkgs.nixlore.dev>
References: <426026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426026/commits/f92d733391e5cdd86fa8b1beb9ac98531ab68f34
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chainguard-dev/apko/compare/refs/tags/v0.29.3...refs/tags/v0.29.7

Changelog: https://github.com/chainguard-dev/apko/releases/tag/v0.29.7

Patch go.mod go directive and chainguard.dev/sdk dependency forcing 1.24.5
to let us build with 1.24.1+
---
 .../ap/apko/allow_go_1_24_1_plus.patch        | 41 +++++++++++++++++++
 pkgs/by-name/ap/apko/package.nix              |  7 ++--
 2 files changed, 45 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ap/apko/allow_go_1_24_1_plus.patch

diff --git a/pkgs/by-name/ap/apko/allow_go_1_24_1_plus.patch b/pkgs/by-name/ap/apko/allow_go_1_24_1_plus.patch
new file mode 100644
index 000000000000..2b102270ab36
--- /dev/null
+++ b/pkgs/by-name/ap/apko/allow_go_1_24_1_plus.patch
@@ -0,0 +1,41 @@
+diff --git a/go.mod b/go.mod
+index 8d65576..023d1e6 100644
+--- a/go.mod
++++ b/go.mod
+@@ -1,6 +1,10 @@
+ module chainguard.dev/apko
+ 
+-go 1.24.5
++go 1.24.1
++
++toolchain go1.24.4
++
++replace chainguard.dev/sdk v0.1.36 => chainguard.dev/sdk v0.1.34
+ 
+ require (
+ 	chainguard.dev/sdk v0.1.36
+diff --git a/go.sum b/go.sum
+index 25dcdf1..0a8714b 100644
+--- a/go.sum
++++ b/go.sum
+@@ -1,7 +1,7 @@
+ chainguard.dev/go-grpc-kit v0.17.11 h1:m4ZL2yg6sSrdPA593qVh9KHTZ+XOmLwqv3Jt5vT0FuU=
+ chainguard.dev/go-grpc-kit v0.17.11/go.mod h1:aYlrvAscMZBtVIA7bykUWfbjhL2fDoUCECHvopC2xWY=
+-chainguard.dev/sdk v0.1.36 h1:YzxE7ZccR32spQ3i8boN6eDEYlvhV17r8fdpI9vdOgE=
+-chainguard.dev/sdk v0.1.36/go.mod h1:4HOnG9fVNC9ruzkJLMWWUNM1iVxxBL+bKqj0STERbcs=
++chainguard.dev/sdk v0.1.34 h1:zyjsvF0WwdrOGAzhr4o6pDr+Xo71hlhvIzjHSff82Ks=
++chainguard.dev/sdk v0.1.34/go.mod h1:H5m0z1Z0mNK1gPu8/b2u6JxQGhZ5JqpK1ahvh/BQgl0=
+ cloud.google.com/go v0.26.0/go.mod h1:aQUYkXzVsufM+DwF1aE+0xfcU+56JwCaLick0ClmMTw=
+ cloud.google.com/go/auth v0.16.2 h1:QvBAGFPLrDeoiNjyfVunhQ10HKNYuOwZ5noee0M5df4=
+ cloud.google.com/go/auth v0.16.2/go.mod h1:sRBas2Y1fB1vZTdurouM0AzuYQBMZinrUYL8EufhtEA=
+@@ -472,8 +472,8 @@ gopkg.in/yaml.v3 v3.0.0-20200313102051-9f266ea9e77c/go.mod h1:K4uyk7z7BCEPqu6E+C
+ gopkg.in/yaml.v3 v3.0.0-20210107192922-496545a6307b/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
+ gopkg.in/yaml.v3 v3.0.1 h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
+ gopkg.in/yaml.v3 v3.0.1/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
+-gotest.tools/v3 v3.5.2 h1:7koQfIKdy+I8UTetycgUqXWSDwpgv193Ka+qRsmBY8Q=
+-gotest.tools/v3 v3.5.2/go.mod h1:LtdLGcnqToBH83WByAAi/wiwSFCArdFIUV/xxN4pcjA=
++gotest.tools/v3 v3.0.3 h1:4AuOwCGf4lLR9u3YOe2awrHygurzhO/HeQ6laiA6Sx0=
++gotest.tools/v3 v3.0.3/go.mod h1:Z7Lb0S5l+klDB31fvDQX8ss/FlKDxtlFlw3Oa8Ymbl8=
+ honnef.co/go/tools v0.0.0-20180728063816-88497007e858/go.mod h1:rf3lG4BRIbNafJWhAfAdb/ePZxsR/4RtNHQocxwk9r4=
+ honnef.co/go/tools v0.0.0-20190102054323-c2f93a96b099/go.mod h1:rf3lG4BRIbNafJWhAfAdb/ePZxsR/4RtNHQocxwk9r4=
+ honnef.co/go/tools v0.0.0-20190523083050-ea95bdfd59fc/go.mod h1:rf3lG4BRIbNafJWhAfAdb/ePZxsR/4RtNHQocxwk9r4=
diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 1ed8cfd79d64..8074ce0c87e3 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "apko";
-  version = "0.29.3";
+  version = "0.29.7";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = "apko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3BmWxHhpdkJ7Zyd+K+YS/u4cIiwPsNGaYNvb6ZrIaeQ=";
+    hash = "sha256-DY/Ox/AsDc04ayWwESis7X6OHgwljYJEByLWJb78ClU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,8 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-gN8lAmLJmoGQA0l62d4EPx2w2SbhUwbNYhIcyAamaqU=";
+  patches = [ ./allow_go_1_24_1_plus.patch ];
+  vendorHash = "sha256-W3TTX5fP0c0xO4kowz7zbU/gYkMPYB9rC8LzISZx+7g=";
 
   nativeBuildInputs = [ installShellFiles ];
 
