From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wolfentext3d: init at 0.9.1
Date: Sat, 16 May 2026 15:15:58 +0000
Message-ID: <520971.patch.ad9143ae3778@nixpkgs.nixlore.dev>
In-Reply-To: <520971@nixpkgs.nixlore.dev>
References: <520971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520971/commits/ad9143ae37783e77c9aca43c65c8f89cf753271c
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfentext3d/package.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wo/wolfentext3d/package.nix

diff --git a/pkgs/by-name/wo/wolfentext3d/package.nix b/pkgs/by-name/wo/wolfentext3d/package.nix
new file mode 100644
index 000000000000..3ddb5c011576
--- /dev/null
+++ b/pkgs/by-name/wo/wolfentext3d/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ruby,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wolfentext3d";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "AtomicPair";
+    repo = "wolfentext3d";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4ZJbzDMuj8nGYqsD97p0B4q3J+Lm12rE8f//Mr2vbKk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 wolfentext.rb $out/share/wolfentext3d/wolfentext.rb
+
+    makeWrapper ${lib.getExe ruby} $out/bin/wolfentext3d \
+    --add-flags "$out/share/wolfentext3d/wolfentext.rb"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Wolfentext3D is a ASCII-art CLI game based on a classic game Wolfenstein";
+    homepage = "https://github.com/AtomicPair/wolfentext3d";
+    mainProgram = "wolfentext3d";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
