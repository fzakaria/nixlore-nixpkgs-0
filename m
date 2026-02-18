From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morse-linux: init at 2.6
Date: Wed, 18 Feb 2026 01:08:21 +0000
Message-ID: <491563.patch.2a5d552fd33e@nixpkgs.nixlore.dev>
In-Reply-To: <491563@nixpkgs.nixlore.dev>
References: <491563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491563/commits/2a5d552fd33e639384f013865181b1a630209bd7
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morse-linux/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mo/morse-linux/package.nix

diff --git a/pkgs/by-name/mo/morse-linux/package.nix b/pkgs/by-name/mo/morse-linux/package.nix
new file mode 100644
index 000000000000..7d0a5be31e4f
--- /dev/null
+++ b/pkgs/by-name/mo/morse-linux/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  alsa-lib,
+  pulseaudio,
+  pkg-config,
+  xmlto,
+  docbook_xsl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "morse";
+  version = "2.6";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "morse-classic";
+    tag = finalAttrs.version;
+    hash = "sha256-wk/Jcp2YWUlecV3OMELD6IWrlj3IC8kh0U4geMxG4fw=";
+  };
+
+  buildInputs = [
+    alsa-lib
+    pulseaudio
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    xmlto
+    docbook_xsl
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "xmlto" "xmlto --skip-validation"
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu99";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 morse -t "$out/bin/"
+    install -Dm755 QSO -t "$out/bin/"
+    install -Dm644 morse.1 -t "$out/share/man/man1/"
+    install -Dm644 QSO.1 -t "$out/share/man/man1/"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Training program about morse-code for aspiring radio hams";
+    homepage = "https://gitlab.com/esr/morse-classic";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      matthewcroughan
+      sarcasticadmin
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "morse";
+  };
+})
