From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "todoman: fix build"
Date: Thu, 29 Oct 2026 22:37:38 +0000
Message-ID: <580711.patch.ba31bfda7f83@nixpkgs.nixlore.dev>
In-Reply-To: <580711@nixpkgs.nixlore.dev>
References: <580711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580711/commits/ba31bfda7f830cccbc4e9f746317a5c72d67f909
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2e3c2685339b1e6ba0c5f860a292b769b61ed5e5, since
 #573479 is on staging-next by now.
---
 pkgs/by-name/to/todoman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index 9ddacb728746..0685938e884d 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -62,8 +62,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    # TODO: Split into separate strings again once #573479 arrives in master
-    "singlehtml man"
+    "singlehtml"
+    "man"
   ];
 
   preInstallSphinx = ''
