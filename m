From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype-heart: Disable automatic updates
Date: Sat, 18 Oct 2025 18:06:49 +0000
Message-ID: <453286.patch.4d1ea335e935@nixpkgs.nixlore.dev>
In-Reply-To: <453286@nixpkgs.nixlore.dev>
References: <453286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453286/commits/4d1ea335e935fad80cd3a3a598f8c7da49319707
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anytype-heart should be updated only together with the anytype package,
 and only to the specific version required by the anytype package.
---
 pkgs/by-name/an/anytype-heart/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 63224ae3fe9f..298e7313c18e 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
   #  https://github.com/anyproto/anytype-ts/blob/v<anytype-ts-version>/middleware.version
   version = "0.44.5";
 
+  # Update only together with 'anytype' package.
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-heart";
