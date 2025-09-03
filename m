From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: add support for fish
Date: Wed, 03 Sep 2025 19:52:08 +0000
Message-ID: <439958.patch.74e12b29abe1@nixpkgs.nixlore.dev>
In-Reply-To: <439958@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958/commits/74e12b29abe19eb110d95fcef42f85ba72a6424c
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for fish via `fzf-git.fish`.
---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index 7899c70f5a71..380441e36dc7 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -14,6 +14,7 @@
   util-linux,
   xdg-utils,
   zsh,
+  fish,
   unstableGitUpdater,
 }:
 
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
   };
 
   dontBuild = true;
+  doInstallCheck = true;
 
   postPatch = ''
     sed -i \
@@ -50,17 +52,30 @@ stdenv.mkDerivation rec {
       -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/${pname}/fzf-git.sh," \
       -e "/__fzf_git=.*readlink.*/d" \
       fzf-git.sh
+
+    sed -i \
+      -e "s,\bbash\b,${bash}/bin/bash," \
+      -e "s,\''$fzf_git_sh_path\b,$out/share/${pname}," \
+      fzf-git.fish
   '';
 
   installPhase = ''
     install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
+    install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
+  '';
+
+  # Smoke test
+  installCheckPhase = ''
+    export HOME=$(mktemp -d)
+    ${bash}/bin/bash -c "source $out/share/${pname}/fzf-git.sh"
+    ${fish}/bin/fish -c "source $out/share/${pname}/fzf-git.fish"
   '';
 
   passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
     homepage = "https://github.com/junegunn/fzf-git.sh";
-    description = "Bash and zsh key bindings for Git objects, powered by fzf";
+    description = "Bash, zsh and fish key bindings for Git objects, powered by fzf";
     license = licenses.mit;
     maintainers = with maintainers; [ deejayem ];
     platforms = platforms.all;
