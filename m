From: "Michael Adler" <michael.adler@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensc: use regex to determine release tags
Date: Tue, 27 Jan 2026 13:52:42 +0000
Message-ID: <484389.patch.06ffe2b1833a@nixpkgs.nixlore.dev>
In-Reply-To: <484389@nixpkgs.nixlore.dev>
References: <484389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484389/commits/06ffe2b1833a4f18cebd8cd9505389958a7a46f2
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents false updates such as
https://github.com/NixOS/nixpkgs/pull/484332.
---
 pkgs/by-name/op/opensc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
index 1fe90a5082a3..1e98f718bd06 100644
--- a/pkgs/by-name/op/opensc/package.nix
+++ b/pkgs/by-name/op/opensc/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     "completiondir=$(out)/etc"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9\.]+)$" ]; };
 
   meta = {
     description = "Set of libraries and utilities to access smart cards";
