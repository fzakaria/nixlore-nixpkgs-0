From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hunk: move skills to `$out/share/skills/hunk/`
Date: Tue, 11 Aug 2026 07:02:13 +0000
Message-ID: <551371.patch.0a612d515c44@nixpkgs.nixlore.dev>
In-Reply-To: <551371@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371/commits/0a612d515c443a03f7deb4921d26f3c82bfb31cb
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the layout agreed in NixOS/nixpkgs#547426 and drop the
`$out/skills` symlink. Patch `paths.ts`` so `hunk skill path` still
resolves the bundled skill from the share tree.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/hu/hunk/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index d3a07d79ee59..b92f83f738a7 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -71,6 +71,16 @@ stdenv.mkDerivation {
     writableTmpDirAsHomeHook
   ];
 
+  # Teach `hunk skill path` to find the FHS layout under share/skills/$pname
+  # (https://github.com/NixOS/nixpkgs/issues/547426) instead of $out/skills.
+  postPatch = ''
+    substituteInPlace src/core/paths.ts \
+      --replace-fail \
+        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),' \
+        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),
+    join("share", "skills", "${pname}", "hunk-review", "SKILL.md"),'
+  '';
+
   configurePhase = ''
     runHook preConfigure
 
@@ -100,9 +110,8 @@ stdenv.mkDerivation {
     runHook preInstall
 
     install -Dm755 hunk $out/bin/hunk
-    mkdir -p $out/share/hunk
-    cp -R skills $out/share/hunk/skills
-    ln -s share/hunk/skills $out/skills
+    mkdir -p $out/share/skills
+    cp -R skills $out/share/skills/$pname
 
     runHook postInstall
   '';
@@ -121,6 +130,7 @@ stdenv.mkDerivation {
     runHook preInstallCheck
 
     $out/bin/hunk --version | grep -F ${version}
+    test -f $out/share/skills/$pname/hunk-review/SKILL.md
     test -f "$($out/bin/hunk skill path)"
 
     runHook postInstallCheck
