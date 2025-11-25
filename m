From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] removed readme, and updated hashes
Date: Tue, 25 Nov 2025 18:48:47 +0000
Message-ID: <465019.patch.02fb0d41339f@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/02fb0d41339f1b63be1c788cb441a37593d40e6f
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/README.md   | 51 -----------------------------
 pkgs/by-name/fl/fladder/package.nix |  4 +--
 2 files changed, 2 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/fl/fladder/README.md

diff --git a/pkgs/by-name/fl/fladder/README.md b/pkgs/by-name/fl/fladder/README.md
deleted file mode 100644
index 1c4693224bd9..000000000000
--- a/pkgs/by-name/fl/fladder/README.md
+++ /dev/null
@@ -1,51 +0,0 @@
-# Building Fladder
-
-This package has placeholder hashes that need to be resolved during the build process.
-
-## Getting the correct hashes
-
-1. First, try to build the package:
-   ```bash
-   nix-build -A fladder
-   ```
-
-2. The build will fail with an error showing the expected hash for the source. Update the `hash` in `package.nix`:
-   ```nix
-   src = fetchFromGitHub {
-     owner = "DonutWare";
-     repo = "Fladder";
-     rev = "v0.8.0";
-     hash = "sha256-...";  # Replace with the hash from error message
-   };
-   ```
-
-3. Try building again. It will now fail with the git dependency hash. Update `media_kit-hash`:
-   ```nix
-   gitHashes =
-     let
-       media_kit-hash = "sha256-...";  # Replace with hash from error message
-     in
-     { ... };
-   ```
-
-4. Continue building and fixing hashes until the package builds successfully.
-
-## Testing the package
-
-Once built successfully:
-
-```bash
-# Run the application
-./result/bin/fladder
-
-# Or install it to your profile
-nix-env -f . -iA fladder
-```
-
-## Dependencies
-
-This package requires:
-- Flutter 3.35
-- mpv-unwrapped (for media playback)
-- sqlite (for database)
-- Standard GTK3/Linux desktop dependencies
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 001247f7fb07..e6086d7591d7 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -16,7 +16,7 @@ flutter335.buildFlutterApplication {
     owner = "DonutWare";
     repo = "Fladder";
     rev = "v0.8.0";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    hash = "sha256-Rpnf4fYsChbCsezBtmqQ8xkaj6HmfnDPvZLSZjPEPJ0=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -37,7 +37,7 @@ flutter335.buildFlutterApplication {
   gitHashes =
     let
       # Most dependencies come from DonutWare/media-kit with shared hash
-      media_kit-hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      media_kit-hash = "sha256-Vw/XMFa4TBHS69fJcnCOKfEuTCuZ+Yqdz/WPMLIXQEk=";
     in
     {
       media_kit = media_kit-hash;
