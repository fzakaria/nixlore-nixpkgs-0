From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daggerfall-unity: Bump version name
Date: Thu, 08 Oct 2026 12:12:41 +0000
Message-ID: <571698.patch.bc590a853af1@nixpkgs.nixlore.dev>
In-Reply-To: <571698@nixpkgs.nixlore.dev>
References: <571698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571698/commits/bc590a853af1dabf2b182025bf47dcf5cc36c6f6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the Linux package is unchanged, and is only reuploaded here
> for consistency. Linux is not deemed as vulnerable as other platforms,
> due to how dynamically loaded code is already handled on Linux
> operating systems. Linux users will not see any difference on this
> update.
---
 pkgs/by-name/da/daggerfall-unity/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 2a94cbc6b451..ed69995db24d 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -41,10 +41,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "1.1.1";
+  zipVersion = "1.1.1";
+  version = "${finalAttrs.zipVersion}-cve-2025";
 
   src = fetchzip {
-    url = "https://github.com/Interkarma/daggerfall-unity/releases/download/v${finalAttrs.version}/dfu_linux_64bit-v${finalAttrs.version}.zip";
+    url = "https://github.com/Interkarma/daggerfall-unity/releases/download/v${finalAttrs.version}/dfu_linux_64bit-v${finalAttrs.zipVersion}.zip";
     hash = "sha256-JuhhVLpREM9e9UtlDttvFUhHWpH7Sh79OEo1OM4ggKA=";
     stripRoot = false;
   };
