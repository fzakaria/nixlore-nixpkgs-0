From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: Enable __structuredAttrs and strictDeps
Date: Thu, 19 Nov 2026 08:49:54 +0000
Message-ID: <590285.patch.25bffafc6c79@nixpkgs.nixlore.dev>
In-Reply-To: <590285@nixpkgs.nixlore.dev>
References: <590285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590285/commits/25bffafc6c7952f05cae65f11a0564a47c30a3e5
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0170af29fd30..a5f26c94cb9d 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -657,6 +657,9 @@ lib.fix (
 
       pos = builtins.unsafeGetAttrPos "pname" args;
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       prePhases = [ "setupCompilerEnvironmentPhase" ];
       preConfigurePhases = [ "compileBuildDriverPhase" ];
       preInstallPhases = [ "haddockPhase" ];
