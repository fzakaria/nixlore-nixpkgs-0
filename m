From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/93] coursier: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:02 +0000
Message-ID: <516961.patch.7d17c04cb342@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/7d17c04cb342177aef9a547172dcce77b3c417da
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coursier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index 37956eb27c4a..ab40e8bdfe96 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -55,14 +55,14 @@ stdenv.mkDerivation rec {
         nix
       ]
     }
-    oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
+    oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion coursier" | tr -d '"')"
     latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags https://github.com/coursier/coursier.git 'v*.*.*' | tail --lines=1 | cut --delimiter='/' --fields=3 | sed 's|^v||g')"
     if [ "$oldVersion" != "$latestTag" ]; then
       nixpkgs="$(git rev-parse --show-toplevel)"
       default_nix="$nixpkgs/pkgs/development/tools/coursier/default.nix"
-      update-source-version ${pname} "$latestTag" --version-key=version --print-changes
+      update-source-version coursier "$latestTag" --version-key=version --print-changes
     else
-      echo "${pname} is already up-to-date"
+      echo "coursier is already up-to-date"
     fi
   '';
 
