From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] cairo: fix Darwin X11 conditional
Date: Fri, 25 Jul 2025 18:59:07 +0000
Message-ID: <428426.patch.5af0d51d3d57@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/5af0d51d3d579d16ab9fa4b4f07b865ec0d42f98
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://github.com/NixOS/nixpkgs/pull/257301#issuecomment-2498387090>.

Fixes: 2c0a4f46b95cdd7403ff35f9c5a2a4805fc051f2
---
 pkgs/by-name/ca/cairo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 727afc713046..a6bc104bd32a 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -14,7 +14,7 @@
   libpng,
   pixman,
   zlib,
-  x11Support ? !stdenv.hostPlatform.isDarwin || true,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
   libXext,
   libXrender,
   gobjectSupport ? true,
