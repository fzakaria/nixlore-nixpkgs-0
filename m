From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pretix: fix build with djangorestframework 3.17
Date: Mon, 25 May 2026 09:50:05 +0000
Message-ID: <523937.patch.2b7543024fbb@nixpkgs.nixlore.dev>
In-Reply-To: <523937@nixpkgs.nixlore.dev>
References: <523937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523937/commits/2b7543024fbb5cd216809f76ba039e8c9b0e262d
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream compatibility patch d765a89139b2b28fa82145fb6f7e213ad46c086b so pretix accepts djangorestframework 3.17 at runtime.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/pr/pretix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index b0cd94ad313b..cc442228c98f 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
   libredirect,
   nodejs,
@@ -84,6 +85,10 @@ python.pkgs.buildPythonApplication rec {
   pyproject = true;
 
   patches = [
+    (fetchpatch {
+      url = "https://github.com/pretix/pretix/commit/d765a89139b2b28fa82145fb6f7e213ad46c086b.patch";
+      hash = "sha256-we1TKu3mxsM3CEP5aCsdb3XGlYXbfa0hGWgjrljylKU=";
+    })
     # Discover pretix.plugin entrypoints during build and add them into
     # INSTALLED_APPS, so that their static files are collected.
     ./plugin-build.patch
