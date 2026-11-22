From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbforth: fix update script
Date: Sun, 22 Nov 2026 16:04:21 +0000
Message-ID: <591775.patch.9a275ee62b5c@nixpkgs.nixlore.dev>
In-Reply-To: <591775@nixpkgs.nixlore.dev>
References: <591775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591775/commits/9a275ee62b5c09f4e1d5e6650c26b01d3230c1f6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gb/gbforth/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
index 9da7e3bf1969..249c4e5852f9 100644
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ b/pkgs/by-name/gb/gbforth/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "gbforth";
-  version = "0-unstable-2025-10-08";
+  version = "0-unstable-2025-10-09";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -50,7 +50,8 @@ stdenv.mkDerivation {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  # Upstream tags are not versions
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     homepage = "https://gbforth.org/";
