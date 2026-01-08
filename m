From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2025.09.2+418 -> 2026.01.0+392
Date: Thu, 08 Jan 2026 14:42:04 +0000
Message-ID: <477606.c3724186027@nixpkgs.nixlore.dev>
In-Reply-To: <477606@nixpkgs.nixlore.dev>
References: <477606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477606#issuecomment-3724186027
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working with

```
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index b4be87ee366f..99cad160ef41 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -191,7 +191,8 @@ stdenv.mkDerivation rec {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
     # on Darwin, cmake uses find_library to locate R instead of using the PATH
-    NIX_LDFLAGS = "-L${R}/lib/R/lib";
+    # Also add Foundation framework for Objective-C code in Keychain.mm
+    NIX_LDFLAGS = "-L${R}/lib/R/lib" + lib.optionalString stdenv.hostPlatform.isDarwin " -framework Foundation";
 
     RSTUDIO_VERSION_MAJOR = lib.versions.major version;
     RSTUDIO_VERSION_MINOR = lib.versions.minor version;
bash: warning: setlocale: LC_COLLATE: cannot change locale (): No such file or directory
```
