From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-now: init at 0.1.1.0
Date: Wed, 17 Dec 2025 10:35:53 +0000
Message-ID: <471624.patch.3d107cfe129c@nixpkgs.nixlore.dev>
In-Reply-To: <471624@nixpkgs.nixlore.dev>
References: <471624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471624/commits/3d107cfe129c6f23392d67e39e8824eb6df32990
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-now is a command-line tool for creating light and temporary
commits. It allows quick snapshot commits during development that
can later be rebased into proper commits.

https://github.com/iwata/git-now
---
 pkgs/by-name/gi/git-now/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-now/package.nix

diff --git a/pkgs/by-name/gi/git-now/package.nix b/pkgs/by-name/gi/git-now/package.nix
new file mode 100644
index 000000000000..5479a46ee453
--- /dev/null
+++ b/pkgs/by-name/gi/git-now/package.nix
@@ -0,0 +1,68 @@
+{
+  fetchFromGitHub,
+  git,
+  lib,
+  makeWrapper,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "git-now";
+  version = "0.1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "iwata";
+    repo = "git-now";
+    rev = "v${version}";
+    hash = "sha256-r1Xl9i2SXkaxVBjChdsnqgsex8f+AyVsPbBMwLHOVpM=";
+  };
+
+  shFlagsSrc = fetchFromGitHub {
+    owner = "nvie";
+    repo = "shFlags";
+    rev = "2fb06af13de884e9680f14a00c82e52a67c867f1";
+    hash = "sha256-Xp+2MOIRpe06DoD4+QV8pE+oEdgFQB7/J0jgfV/6WqQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/git-now
+
+    # Copy shFlags library
+    cp $shFlagsSrc/src/shflags $out/share/git-now/
+
+    # Copy common file and shFlags symlink to bin (where scripts expect them)
+    cp gitnow-common $out/bin/
+    ln -s $out/share/git-now/shflags $out/bin/gitnow-shFlags
+
+    # Copy main scripts
+    cp git-now $out/bin/
+    cp git-now-add $out/bin/
+    cp git-now-grep $out/bin/
+    cp git-now-push $out/bin/
+    cp git-now-rebase $out/bin/
+
+    # Make main script executable (subcommands are sourced, not executed directly)
+    chmod +x $out/bin/git-now
+
+    # Only wrap the main git-now script - subcommands are sourced by it
+    wrapProgram "$out/bin/git-now" \
+      --prefix PATH : "${lib.makeBinPath [ git ]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Git command for light and temporary commits";
+    homepage = "https://github.com/iwata/git-now";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    platforms = lib.platforms.unix;
+    mainProgram = "git-now";
+  };
+}
