From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pods: add versionCheckHook
Date: Sun, 26 Oct 2025 15:03:56 +0000
Message-ID: <455899.patch.bce7ead8ba8a@nixpkgs.nixlore.dev>
In-Reply-To: <455899@nixpkgs.nixlore.dev>
References: <455899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455899/commits/bce7ead8ba8a2a73790d2b3482f8dfc9a3e12e3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de228a6a4884e2e8c5231dbffc88d495a5c01a38)
---
 pkgs/by-name/po/pods/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/pods/package.nix b/pkgs/by-name/po/pods/package.nix
index 7c2cc9b1066e..634e08a6cdd9 100644
--- a/pkgs/by-name/po/pods/package.nix
+++ b/pkgs/by-name/po/pods/package.nix
@@ -18,6 +18,7 @@
   libadwaita,
   libpanel,
   vte-gtk4,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -66,6 +67,10 @@ stdenv.mkDerivation rec {
     vte-gtk4
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
   passthru = {
     updateScript = nix-update-script { };
   };
