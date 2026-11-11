From: "Sped0n" <hi@sped0n.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diun: allow local networking for Darwin tests
Date: Wed, 11 Nov 2026 03:56:37 +0000
Message-ID: <586543.patch.d1bbbbc8d456@nixpkgs.nixlore.dev>
In-Reply-To: <586543@nixpkgs.nixlore.dev>
References: <586543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586543/commits/d1bbbbc8d456ca3c3a9f163ebe719db2b1e58baa
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sped0n <hi@sped0n.com>
---
 pkgs/by-name/di/diun/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
index 8c00f16c5012..4bfc83147b16 100644
--- a/pkgs/by-name/di/diun/package.nix
+++ b/pkgs/by-name/di/diun/package.nix
@@ -29,6 +29,8 @@ buildGo126Module (finalAttrs: {
     "main.version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags =
     let
       # these tests require a network connection
