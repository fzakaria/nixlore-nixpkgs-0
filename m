From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemoon: init at 2.13
Date: Sat, 27 Sep 2025 14:37:55 +0000
Message-ID: <446658.patch.68acf43ca24f@nixpkgs.nixlore.dev>
In-Reply-To: <446658@nixpkgs.nixlore.dev>
References: <446658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446658/commits/68acf43ca24fa047fd1b1c9a6b36ca2743d4a7d0
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemoon/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluemoon/package.nix

diff --git a/pkgs/by-name/bl/bluemoon/package.nix b/pkgs/by-name/bl/bluemoon/package.nix
new file mode 100644
index 000000000000..1c641912d059
--- /dev/null
+++ b/pkgs/by-name/bl/bluemoon/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  asciidoctor,
+  fetchFromGitLab,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluemoon";
+  version = "2.13";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "bluemoon";
+    tag = finalAttrs.version;
+    hash = "sha256-zZ9saECg5fqC+VEMHi4TtJopOo9R8dKmxlZ8mKN5khU=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-quiet '//usr' '/usr' \
+      --replace-fail '$(DESTDIR)/usr' '/usr' \
+      --replace-fail ' /usr' ' ${placeholder "out"}'
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ asciidoctor ];
+  buildInputs = [ ncurses ];
+
+  buildFlags = [
+    "bluemoon"
+    "bluemoon.6"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blue Moon card solitaire game with a TUI";
+    homepage = "https://gitlab.com/esr/bluemoon";
+    changelog = "https://gitlab.com/esr/bluemoon/-/blob/${finalAttrs.version}/NEWS.adoc";
+    license = lib.licenses.bsd2;
+    mainProgram = "bluemoon";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
