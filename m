From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfalyzer: mark as broken when pypdf >= 7
Date: Thu, 12 Nov 2026 18:36:57 +0000
Message-ID: <587305.patch.deaa34a63f26@nixpkgs.nixlore.dev>
In-Reply-To: <587305@nixpkgs.nixlore.dev>
References: <587305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587305/commits/deaa34a63f26922502745291c88f99a5a441b112
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfalyzer/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfalyzer/package.nix b/pkgs/by-name/pd/pdfalyzer/package.nix
index 7bc9c2a9630d..262b0645e150 100644
--- a/pkgs/by-name/pd/pdfalyzer/package.nix
+++ b/pkgs/by-name/pd/pdfalyzer/package.nix
@@ -49,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pdfalyzer";
-    broken = stdenv.hostPlatform.isDarwin;
+    # DeprecationError breaks the the dependencies check with pypdf 7
+    broken = stdenv.hostPlatform.isDarwin || python3Packages.pypdf.version >= "7.0.0";
   };
 })
