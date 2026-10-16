From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lasuite-drive: use mcp_1
Date: Fri, 16 Oct 2026 22:08:12 +0000
Message-ID: <575004.patch.aa2c5d9ebd7f@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/aa2c5d9ebd7f2a3e0fcfb849d6d8cd81a7f70d99
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-drive/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 59d643744213..4bf4ad969a84 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -29,7 +29,12 @@ let
 
   python = python3.override {
     self = python;
-    packageOverrides = (self: super: { django = super.django_5; });
+    packageOverrides = (
+      self: super: {
+        django = self.django_5;
+        mcp = self.mcp_1;
+      }
+    );
   };
 
 in
