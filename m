From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemoon: init at 2.15
Date: Thu, 21 May 2026 13:23:21 +0000
Message-ID: <522654.patch.b31abe3fd302@nixpkgs.nixlore.dev>
In-Reply-To: <522654@nixpkgs.nixlore.dev>
References: <522654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522654/commits/b31abe3fd302830ca7b2a47e0b855f825423b20e
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemoon/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluemoon/package.nix

diff --git a/pkgs/by-name/bl/bluemoon/package.nix b/pkgs/by-name/bl/bluemoon/package.nix
new file mode 100644
index 000000000000..49e722342790
--- /dev/null
+++ b/pkgs/by-name/bl/bluemoon/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  ncurses,
+  asciidoctor,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluemoon";
+  version = "2.15";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "bluemoon";
+    tag = finalAttrs.version;
+    hash = "sha256-3CNeiA7K8JkBXTYzq787QgVHfVvYXZ/0uRqVCZ5mMZo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [ asciidoctor ];
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  preInstall = ''
+    make bluemoon.6
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ncurses based solitaire TUI card game";
+    homepage = "https://gitlab.com/esr/bluemoon";
+    mainProgram = "bluemoon";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
