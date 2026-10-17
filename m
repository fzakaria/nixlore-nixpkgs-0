From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flutter: remove timestamp from completion file
Date: Sat, 17 Oct 2026 19:24:38 +0000
Message-ID: <575372.patch.80619c81fb2b@nixpkgs.nixlore.dev>
In-Reply-To: <575372@nixpkgs.nixlore.dev>
References: <575372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575372/commits/80619c81fb2bfe420c87bdc6f5af11122e96d051
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it generates the Bash/Zsh completion files, Flutter includes the
current date and time in a comment, which means the build output differs
every time it's run.  Make the build deterministic by deleting that line
from the generated script.

Fixes #575354
---
 pkgs/development/compilers/flutter/flutter.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index fdd4fca4e7a1..0caafec14a1e 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -139,6 +139,9 @@ let
 
     postInstall = ''
       $out/bin/flutter bash-completion "$TMPDIR/flutter.bash"
+      # Remove timestamps in generated completion file to ensure a
+      # deterministic build.
+      sed -ri '/^## Generated .*Z$/d' "$TMPDIR/flutter.bash"
       installShellCompletion --bash "$TMPDIR/flutter.bash"
       installShellCompletion --zsh "$TMPDIR/flutter.bash"
     '';
