From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tmuxp: relax libtmux constraint
Date: Mon, 12 Oct 2026 00:38:22 +0000
Message-ID: <573028.patch.ac8360fbb7c8@nixpkgs.nixlore.dev>
In-Reply-To: <573028@nixpkgs.nixlore.dev>
References: <573028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573028/commits/ac8360fbb7c89ac04e863ed5e6dcf99d25153787
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxp 1.74.0 pins libtmux~=0.61.0, which blocks moving libtmux to 0.62.0.
Upstream's test suite gives the same results against libtmux 0.62.0 with tmux 3.8 as it does
against the current libtmux 0.61.0 with tmux 3.7c.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tm/tmuxp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 2908b7f98281..69d7db59c6dc 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -22,6 +22,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  pythonRelaxDeps = [ "libtmux" ];
+
   dependencies = with python3Packages; [
     colorama
     libtmux
