From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxp: drop libtmux version relax
Date: Tue, 01 Dec 2026 17:10:38 +0000
Message-ID: <596184.patch.71e56323ffee@nixpkgs.nixlore.dev>
In-Reply-To: <596184@nixpkgs.nixlore.dev>
References: <596184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596184/commits/71e56323ffee262b6d2f4731fe6babff644fdaa5
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxp 1.84.0 requires libtmux~=0.70.0. The libtmux package in nixpkgs is
now at this version, thus the relax is not necessary.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tm/tmuxp/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 2c49e997c2db..901dbca1bd1e 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -22,8 +22,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  pythonRelaxDeps = [ "libtmux" ];
-
   dependencies = with python3Packages; [
     colorama
     libtmux
