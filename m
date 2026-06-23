From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] pdftitle: use python3Packages.openai
Date: Tue, 23 Jun 2026 12:30:54 +0000
Message-ID: <534570.patch.2498d84c02e6@nixpkgs.nixlore.dev>
In-Reply-To: <534570@nixpkgs.nixlore.dev>
References: <534570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534570/commits/2498d84c02e6daaee998a9ee77a2b932ba3743e5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openai function argument shadowed the `with python3Packages` scope,
so withOpenai injected the top-level CLI application into the Python
dependencies instead of the library. Also unblocks dropping the
top-level openai attribute, whose CLI was removed upstream in v2.35.0.
---
 pkgs/by-name/pd/pdftitle/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdftitle/package.nix b/pkgs/by-name/pd/pdftitle/package.nix
index d28ca7f8e281..2e402c91cb3f 100644
--- a/pkgs/by-name/pd/pdftitle/package.nix
+++ b/pkgs/by-name/pd/pdftitle/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  openai,
   pdfminer,
 
   withOpenai ? false,
