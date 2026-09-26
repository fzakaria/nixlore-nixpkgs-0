From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/51] paperclip: pin hosted-qualified native cancellation candidate
Date: Sat, 26 Sep 2026 21:00:58 +0000
Message-ID: <567242.patch.e81f0d161e38@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/e81f0d161e38d7c34f82535a9bb93c12a5024ea5
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 39f1034e02b1..fb5d39e30310 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -28,13 +28,13 @@
   wget,
 }:
 let
-  version = "0.3.1-unstable-2026-09-30";
+  version = "0.3.1-unstable-2026-10-02";
   # Draft packaging source. Replace with a paperclipai release before merging.
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "1d156b4624dfba80e6f3275f7ea55ab0e7aa24bd";
-    hash = "sha256-42T3K78bY4kAulBC/C09nFhr+Mab9GhWPTFKfyci6EE=";
+    rev = "24f90e874754eb2f23692c0f161a6ba2d98848ed";
+    hash = "sha256-UyebY2qfy6vhT1B9msonvYweu7seXaG3b6eSDfzjuNM=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
@@ -107,8 +107,8 @@ let
       pnpm config set fetch-retry-mintimeout 20000
       pnpm config set fetch-retry-maxtimeout 120000
       pnpm config set fetch-timeout 600000
-      # Upstream's bot owns the source lock and does not update it on PRs.
-      # Pin the qualified resolution here, with pnpm 10's SHA-256 patch hashes.
+      # Preserve the source dependency resolution; normalize only pnpm 10's
+      # SHA-256 patch hashes and lockfile serialization.
       # Both dependency fetching and the offline build consume the same bytes.
       cp ${./pnpm-lock.yaml} pnpm-lock.yaml
     '';
