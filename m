From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deploy-rs: 0-unstable-2026-02-02 -> 0-unstable-2026-09-14
Date: Thu, 17 Sep 2026 17:56:54 +0000
Message-ID: <564302.patch.262694133068@nixpkgs.nixlore.dev>
In-Reply-To: <564302@nixpkgs.nixlore.dev>
References: <564302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564302/commits/2626941330681cfe063cd54781175b0896d68558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/serokell/deploy-rs/compare/77c906c0ba56aabdbc72041bf9111b565cdd6171...e760371d631165e7d8de5b0dcf148e21ec4c16f0
(cherry picked from commit 711113a826734633f3b087f21550d2b4e499e6ed)
---
 pkgs/by-name/de/deploy-rs/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index 2d72b105f287..0b1d3b22ae8d 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -7,16 +7,21 @@
 
 rustPlatform.buildRustPackage {
   pname = "deploy-rs";
-  version = "0-unstable-2026-02-02";
+  version = "0-unstable-2026-09-14";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "77c906c0ba56aabdbc72041bf9111b565cdd6171";
-    hash = "sha256-hwsYgDnby50JNVpTRYlF3UR/Rrpt01OrxVuryF40CFY=";
+    rev = "e760371d631165e7d8de5b0dcf148e21ec4c16f0";
+    hash = "sha256-UXFQ7tFiwn8sPz0EV4CBB2PCf/ZiGIHWn/6MXk81Lxs=";
   };
 
-  cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
+  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
+
+  # Tests use the FSEvents API on macOS, which the darwin sandbox blocks by default
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.FSEvents"))
+  '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
