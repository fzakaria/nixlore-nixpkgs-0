From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hunk: drop redundant skill install-check
Date: Tue, 11 Aug 2026 07:02:14 +0000
Message-ID: <551371.patch.bec4e712b2fd@nixpkgs.nixlore.dev>
In-Reply-To: <551371@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371/commits/bec4e712b2fdf4c136ec28f0e0a5b7c093ada190
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/hu/hunk/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index b92f83f738a7..93035361efc0 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -110,8 +110,8 @@ stdenv.mkDerivation {
     runHook preInstall
 
     install -Dm755 hunk $out/bin/hunk
-    mkdir -p $out/share/skills
-    cp -R skills $out/share/skills/$pname
+    mkdir -p $out/share/skills/$pname/hunk-review
+    cp skills/hunk-review/SKILL.md $out/share/skills/$pname/hunk-review/SKILL.md
 
     runHook postInstall
   '';
@@ -130,7 +130,6 @@ stdenv.mkDerivation {
     runHook preInstallCheck
 
     $out/bin/hunk --version | grep -F ${version}
-    test -f $out/share/skills/$pname/hunk-review/SKILL.md
     test -f "$($out/bin/hunk skill path)"
 
     runHook postInstallCheck
