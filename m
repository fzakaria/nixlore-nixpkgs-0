From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: restore pure Go builds on other platforms
Date: Thu, 22 Oct 2026 10:42:57 +0000
Message-ID: <577275.patch.43a5358e4598@nixpkgs.nixlore.dev>
In-Reply-To: <577275@nixpkgs.nixlore.dev>
References: <577275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577275/commits/43a5358e4598509c5f16394f458321eae14e3537
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7f0adcde308d64c19c45f205ccd0d43410abcea)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 442f473361ee..04c1a234a6a4 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
@@ -24,6 +25,8 @@ buildGo127Module (finalAttrs: {
   };
 
   vendorHash = null;
+  # Match upstream release builds: CGO is enabled on Linux amd64 and arm64.
+  env.CGO_ENABLED = if with stdenv.hostPlatform; isLinux && (isx86_64 || isAarch64) then "1" else "0";
 
   subPackages =
     lib.optionals withServer [
