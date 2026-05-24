From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvitaire: init at 2022-05-19
Date: Sun, 24 May 2026 19:11:46 +0000
Message-ID: <523730.patch.567a89e46241@nixpkgs.nixlore.dev>
In-Reply-To: <523730@nixpkgs.nixlore.dev>
References: <523730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523730/commits/567a89e46241e36bca54713be362772622e9d3fc
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solvitaire/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/so/solvitaire/package.nix

diff --git a/pkgs/by-name/so/solvitaire/package.nix b/pkgs/by-name/so/solvitaire/package.nix
new file mode 100644
index 000000000000..78e9758b2f0c
--- /dev/null
+++ b/pkgs/by-name/so/solvitaire/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "solvitaire";
+  version = "0-unstable-2022-05-19";
+
+  src = fetchgit {
+    url = "https://git.gir.st/solVItaire.git";
+    rev = "1883ee0c67f3e5f7807f7a886333360e31f804be";
+    hash = "sha256-truPFMojxdUlFzSmcdgt+WurKHKej9/0ETN8YmnmH/c=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  # makeFlags = [
+  #   "CC=${stdenv.cc.targetPrefix}cc"
+  # ];
+
+  buildFlags = [
+    "all"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 sol $out/bin/sol
+    install -Dm755 spider $out/bin/spider
+    install -Dm755 freecell $out/bin/freecell
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Terminal solitaire games like Klondlike, Spider and FreeCell";
+    homepage = "https://gir.st/sol.html";
+    mainProgram = "sol";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+    platforms = lib.platforms.unix;
+  };
+})
