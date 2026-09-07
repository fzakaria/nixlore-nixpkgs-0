From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdutf: split in multiple outputs
Date: Mon, 07 Sep 2026 22:52:58 +0000
Message-ID: <561070.patch.6c3c849e1176@nixpkgs.nixlore.dev>
In-Reply-To: <561070@nixpkgs.nixlore.dev>
References: <561070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561070/commits/6c3c849e117639aa38cfac3ba646edac53612d33
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdutf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index 6157622c3450..6e8bc1c87d9e 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-PKL495sfkRKjHfN4RroW1dwudJV2JWN7ogB8hyDxj5Y=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   # https://github.com/simdutf/simdutf/issues/1032
   # FIXME: remove in next release
   patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
