From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dl-librescore: fix build
Date: Sun, 29 Mar 2026 04:09:52 +0000
Message-ID: <504590.patch.0f377630f783@nixpkgs.nixlore.dev>
In-Reply-To: <504590@nixpkgs.nixlore.dev>
References: <504590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504590/commits/0f377630f7835004cf6c895c3250aa79363e01f1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index a4c46207bc54..caa496bc61a4 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -6,6 +6,7 @@
   fetchpatch,
   python3,
   cctools,
+  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -19,7 +20,10 @@ buildNpmPackage rec {
     hash = "sha256-IuHX4wFhilSK09WWNopHtkAfd9Mm2oo5M2m4KcRkCBE=";
   };
 
-  npmDepsHash = "sha256-DCjN9x6sjw66UIATxhRclJpz6v/1ZVUiGqlbZUDMpBY=";
+  nodejs = nodejs_22;
+
+  npmDepsHash = "sha256-jeo2z0Ha2nn0XHQqXBb2UWpvHXs+64Pz1ny0U8U6Ing=";
+  npmDepsFetcherVersion = 2;
 
   patches = [
     # https://github.com/LibreScore/dl-librescore/pull/144
