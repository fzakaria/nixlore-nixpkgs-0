From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-recent: 2.0.4 -> 2.1.0
Date: Mon, 20 Jul 2026 18:08:31 +0000
Message-ID: <543924.patch.2afb7bd2dda4@nixpkgs.nixlore.dev>
In-Reply-To: <543924@nixpkgs.nixlore.dev>
References: <543924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543924/commits/2afb7bd2dda4b172593e6a00c1f6b09a531e426b
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-recent/package.nix | 33 +++++++++++++++++++-------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git-recent/package.nix b/pkgs/by-name/gi/git-recent/package.nix
index e1c895ce03cb..00c1575ad9d1 100644
--- a/pkgs/by-name/gi/git-recent/package.nix
+++ b/pkgs/by-name/gi/git-recent/package.nix
@@ -3,39 +3,56 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
+  bash,
   gitMinimal,
-  less,
-  util-linuxMinimal,
+  delta,
+  fzf,
+  coreutils,
+  gnugrep,
+  gnused,
+  gawk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-recent";
-  version = "2.0.4";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "paulirish";
     repo = "git-recent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b6AWLEXCOza+lIHlvyYs3M6yHGr2StYXzl7OsA9gv/k=";
+    hash = "sha256-qE6UNNuFfB2n3MuR+9gCRQCJKe0jOgW8ZwzlBZwvkrs=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [ bash ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
   dontBuild = true;
 
   installPhase = ''
     runHook preInstall
 
-    install -D -m755 -t $out/bin git-recent
+    install -Dm755 -t $out/bin git-recent
 
+    patchShebangs $out/bin/git-recent
+
+    # git-recent treats delta as optional and probes PATH at runtime
+    # (`delta || diff-so-fancy`), so keep it after the user's PATH to prefer
+    # any user-provided diff pager.
     wrapProgram $out/bin/git-recent \
       --prefix PATH : "${
         lib.makeBinPath [
           gitMinimal
-          less
-          util-linuxMinimal
+          fzf
+          coreutils
+          gnugrep
+          gnused
+          gawk
         ]
-      }"
+      }" \
+      --suffix PATH : "${lib.makeBinPath [ delta ]}"
 
     runHook postInstall
   '';
