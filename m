From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype-heart: Disable automatic updates
Date: Sat, 18 Oct 2025 17:45:29 +0000
Message-ID: <453281.patch.9e672f43cc9a@nixpkgs.nixlore.dev>
In-Reply-To: <453281@nixpkgs.nixlore.dev>
References: <453281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453281/commits/9e672f43cc9a21a7154b1c08d3f3a78cf2e174ee
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anytype-heart should be updated only together with the anytype package,
 and only to the specific version required by the anytype package.
---
 pkgs/by-name/an/anytype-heart/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 63224ae3fe9f..71e4829f0d4e 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -79,6 +79,9 @@ buildGoModule (finalAttrs: {
   # disable tests to save time, as it's mostly built by users, not CI
   doCheck = false;
 
+  # Disable automatic updates. Update only together with 'anytype' package.
+  passthru.updateScript = null;
+
   meta = {
     description = "Shared library for Anytype clients";
     homepage = "https://anytype.io/";
