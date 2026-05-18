From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onlyoffice-documentserver: add document-formats
Date: Mon, 18 May 2026 13:38:39 +0000
Message-ID: <521578.patch.e9c2b96139a4@nixpkgs.nixlore.dev>
In-Reply-To: <521578@nixpkgs.nixlore.dev>
References: <521578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521578/commits/e9c2b96139a489b71880724e3cee1895470ae70c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: Ic8d2a532669eb0f398a14be6609106eda7e37e89
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/on/onlyoffice-documentserver/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 3960c7d160cd..b2b889c966ef 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -35,6 +35,12 @@ let
     tag = "v9.3.1.1";
     hash = "sha256-+52+MK/8DARJrQRbIpN5nk3j3J9cy6Wd1FDMnCVZKRE=";
   };
+  document-formats-src = fetchFromGitHub {
+    owner = "ONLYOFFICE";
+    repo = "document-formats";
+    tag = "v9.3.1.1";
+    hash = "sha256-HpGhV+PGbQ5hHH6mPQTAdFpBT3nUni4VtDxTExJypAc=";
+  };
   common = buildNpmPackage (finalAttrs: {
     name = "onlyoffice-server-Common";
     src = server-src;
@@ -190,6 +196,7 @@ let
       cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema
 
       ln -s ${document-templates-src} $out/var/www/onlyoffice/documentserver/document-templates
+      ln -s ${document-formats-src} $out/var/www/onlyoffice/documentserver/document-formats
 
       ## required for bwrap --bind
       chmod u+w $out/var
