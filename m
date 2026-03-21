From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedora-backgrounds: switch to replace-fail
Date: Sat, 21 Mar 2026 14:54:35 +0000
Message-ID: <501961.patch.221e42a6d599@nixpkgs.nixlore.dev>
In-Reply-To: <501961@nixpkgs.nixlore.dev>
References: <501961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501961/commits/221e42a6d599ddd64a93dd0739d27b303a115e9b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/fedora-backgrounds/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/misc/fedora-backgrounds/generic.nix b/pkgs/data/misc/fedora-backgrounds/generic.nix
index e3735865927e..1211a29c9f0e 100644
--- a/pkgs/data/misc/fedora-backgrounds/generic.nix
+++ b/pkgs/data/misc/fedora-backgrounds/generic.nix
@@ -20,14 +20,14 @@ stdenvNoCC.mkDerivation {
   postPatch = ''
     for f in default/Makefile extras/Makefile; do
       substituteInPlace $f \
-        --replace "usr/share" "share" \
-        --replace "/usr/bin/" "" \
-        --replace "/bin/" ""
+        --replace-fail "usr/share" "share" \
+        --replace-fail "/usr/bin/" "" \
+        --replace-fail "/bin/" ""
     done
 
     for f in $(find . -name '*.xml'); do
       substituteInPlace $f \
-        --replace "/usr/share" "$out/share"
+        --replace-fail "/usr/share" "$out/share"
     done;
   '';
 
