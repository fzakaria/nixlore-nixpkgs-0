From: "J. Neto" <jnetod@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: add restricted shell command (rbash)
Date: Sat, 27 Dec 2025 16:25:35 +0000
Message-ID: <474591.patch.5758a94de73c@nixpkgs.nixlore.dev>
In-Reply-To: <474591@nixpkgs.nixlore.dev>
References: <474591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474591/commits/5758a94de73cc69cecdd565106a861c4404c5afc
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the manual:

"If Bash is started with the name rbash, or the --restricted or -r option is
supplied at invocation, the shell becomes restricted. A restricted shell is
used to set up an environment more controlled than the standard shell."

https://www.gnu.org/software/bash/manual/html_node/The-Restricted-Shell.html
---
 pkgs/shells/bash/5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 015872e3b2f7..fe5425a8bec5 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -145,6 +145,7 @@ lib.warnIf (withDocs != null)
 
     postInstall = ''
       ln -s bash "$out/bin/sh"
+      ln -s bash "$out/bin/rbash"
       rm -f $out/lib/bash/Makefile.inc
     '';
 
