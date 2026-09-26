From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/51] paperclip: qualify consolidated source and protected API key files
Date: Sat, 26 Sep 2026 21:00:56 +0000
Message-ID: <567242.patch.46da4a722386@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/46da4a722386c3d4b9a7117343fe6b56b1b3230e
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 4361a77c8186..af58757f50f6 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "001a8caa1a7e549a8a331b908050f4d12ec3fbfa";
-    hash = "sha256-4Y4iD4gYNUkkL+YwKFdhHc2TV9M0yLyt0NmeZztidus=";
+    rev = "ab7ab21addba77e4552044ad556d0a73bebdfd7d";
+    hash = "sha256-/nma6Hx9ygYeBkpZrL2oONoIJFQJvXCxfSjCGZ6avcU=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
@@ -225,6 +225,8 @@ runCommand "paperclip-${version}"
     passthru = {
       inherit runtime unwrapped;
       runnerd = runner;
+      # The exact source implements protected POSIX credential-file reads.
+      supportsPaperclipApiKeyFile = true;
     };
   }
   ''
