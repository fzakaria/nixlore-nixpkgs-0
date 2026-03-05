From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] mailpit: fix build on darwin
Date: Thu, 05 Mar 2026 23:38:36 +0000
Message-ID: <497020.patch.24a66353544d@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/24a66353544de17a1f8f1d1b57d9bc7b85e40656
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 3ea3e6d4f077a467f74efd95387b66c1a00b10a0)
---
 pkgs/by-name/ma/mailpit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
index fdc3d4831c2e..39db6f124465 100644
--- a/pkgs/by-name/ma/mailpit/package.nix
+++ b/pkgs/by-name/ma/mailpit/package.nix
@@ -93,6 +93,8 @@ buildGoModule {
     command = ./update.sh;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Email and SMTP testing tool with API for developers";
     homepage = "https://github.com/axllent/mailpit";
