From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 02:40:56 +0000
Message-ID: <562093.patch.5fdf44a457eb@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/5fdf44a457eb2c9ff56515a278a5798d9de0adc8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, 7z fails with:

    Codec Load Error: .../lib/7zip/7z.so : errno=2 : No such file or directory

7z is a frontend that dlopens its archive module from 7z.so. Upstream
names that module 7z.so on all Unix platforms, including darwin.
---
 pkgs/by-name/_7/_7zip-zstd/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7zip-zstd/package.nix b/pkgs/by-name/_7/_7zip-zstd/package.nix
index 90af4468662d..e84cc739cc27 100644
--- a/pkgs/by-name/_7/_7zip-zstd/package.nix
+++ b/pkgs/by-name/_7/_7zip-zstd/package.nix
@@ -119,11 +119,12 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preInstall
 
+      # Upstream always names this module 7z.so on Unix, including Darwin.
       install -Dt "$out/${if isWindows then "bin" else "lib"}/7zip" \
         CPP/7zip/Bundles/Alone/b/*/7za${extensions.executable} \
         CPP/7zip/Bundles/Alone2/b/*/7zz${extensions.executable} \
         CPP/7zip/Bundles/Alone7z/b/*/7zr${extensions.executable} \
-        CPP/7zip/Bundles/Format7zF/b/*/7z${extensions.sharedLibrary} \
+        CPP/7zip/Bundles/Format7zF/b/*/7z${if isWindows then extensions.sharedLibrary else ".so"} \
         CPP/7zip/UI/Console/b/*/7z${extensions.executable}
       install -D CPP/7zip/Bundles/SFXCon/b/*/7zCon${extensions.executable} "$out/lib/7zip/7zCon.sfx"
 
