From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: 4.76.1 -> 4.77.1
Date: Tue, 17 Nov 2026 06:54:06 +0000
Message-ID: <589360.patch.4a46755a8cc4@nixpkgs.nixlore.dev>
In-Reply-To: <589360@nixpkgs.nixlore.dev>
References: <589360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589360/commits/4a46755a8cc4313270f996253cc9d44731d2f7e4
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates the vendoring derivation to fetch all dependencies with all
types of libc. This parameter was introduced in bun 1.4.4.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index f4c5f92f07b9..d9a4e608b5f7 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -15,13 +15,13 @@
 
 let
   pname = "gitlab-ci-local";
-  version = "4.76.1";
+  version = "4.77.1";
 
   src = fetchFromGitHub {
     owner = "firecow";
     repo = "gitlab-ci-local";
     rev = version;
-    hash = "sha256-GnNmpiNhrGrHSnk9hYdL23ONalRFIEaJtbCIiphebak=";
+    hash = "sha256-mjzXwN6DsI0V9sBjWYOCpjbLevjSMwEj1qWEFd4Dylo=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -43,7 +43,7 @@ let
       runHook preBuild
 
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-      bun install --frozen-lockfile --ignore-scripts --no-progress --cpu="*" --os="*"
+      bun install --frozen-lockfile --ignore-scripts --no-progress --cpu="*" --os="*" --libc="*"
 
       runHook postBuild
     '';
@@ -57,7 +57,7 @@ let
       runHook postInstall
     '';
 
-    outputHash = "sha256-yx1ev37/78bjaNcA1/tSxKEn2cHx0CexZByL16AAUvw=";
+    outputHash = "sha256-umGz1tqzNmQxa/KfDEgQne62u7IQzNNrkFC0aLbpNdQ=";
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
