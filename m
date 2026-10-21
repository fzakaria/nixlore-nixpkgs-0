From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoman: fix build
Date: Wed, 21 Oct 2026 13:41:36 +0000
Message-ID: <576839.patch.2e3c2685339b@nixpkgs.nixlore.dev>
In-Reply-To: <576839@nixpkgs.nixlore.dev>
References: <576839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576839/commits/2e3c2685339b1e6ba0c5f860a292b769b61ed5e5
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index 0685938e884d..9ddacb728746 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -62,8 +62,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    "singlehtml"
-    "man"
+    # TODO: Split into separate strings again once #573479 arrives in master
+    "singlehtml man"
   ];
 
   preInstallSphinx = ''
