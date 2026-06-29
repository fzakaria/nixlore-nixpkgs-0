From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lubelogger: add passthru.updateScript
Date: Mon, 29 Jun 2026 16:40:06 +0000
Message-ID: <536723.patch.524b6a52ca36@nixpkgs.nixlore.dev>
In-Reply-To: <536723@nixpkgs.nixlore.dev>
References: <536723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536723/commits/524b6a52ca36343105a990e17b6a1833ef41bfc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should allow automated updates to work when `deps.json` changes between
releases.

(cherry picked from commit 5bd4731d62d2a52027475c75488bc1743fc22973)
---
 pkgs/by-name/lu/lubelogger/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index e118344d264c..bd6410c6d828 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -3,6 +3,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildDotnetModule rec {
@@ -28,6 +29,8 @@ buildDotnetModule rec {
 
   executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Vehicle service records and maintainence tracker";
     longDescription = ''
