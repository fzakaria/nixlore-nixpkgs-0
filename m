From: "GnomedDev" <daisy2005thomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] azahar: Fix loading Vulkan on Darwin
Date: Sun, 22 Mar 2026 11:35:41 +0000
Message-ID: <502181.patch.67eae92a589e@nixpkgs.nixlore.dev>
In-Reply-To: <502181@nixpkgs.nixlore.dev>
References: <502181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502181/commits/67eae92a589e8c8079d312fc354107e693acaae9
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 4dd1370be6a5..a74fbdc83262 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -156,6 +156,9 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+      ${optionalString stdenv.isDarwin "--prefix DYLD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [ moltenvk ]
+      }"}
     )
   '';
 
