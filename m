From: "Korrat" <me@korr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkdt: enable rawler for rawinput
Date: Sun, 17 May 2026 16:37:09 +0000
Message-ID: <521292.patch.d9737530ab3e@nixpkgs.nixlore.dev>
In-Reply-To: <521292@nixpkgs.nixlore.dev>
References: <521292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521292/commits/d9737530ab3e12bbada52b3f85baa122c6846fc5
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, vkdt checks for rustc presence during build to enable raw
input with rawler. This breaks in the nix build, since rustc is not on
PATH. This force-enables raw input via rawler through a make flag,
similar to the upstream flake.

See hanatos/vkdt#201 for upstream discussion of this issue.
---
 pkgs/by-name/vk/vkdt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vk/vkdt/package.nix b/pkgs/by-name/vk/vkdt/package.nix
index 22ab9fb1b9e7..a5a541521d9d 100644
--- a/pkgs/by-name/vk/vkdt/package.nix
+++ b/pkgs/by-name/vk/vkdt/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "DESTDIR=$(out)"
     "prefix="
+    "VKDT_USE_RAWINPUT=2"
     "VKDT_USE_MCRAW=false" # TODO: support mcraw
   ];
 
