From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciijump: init at 1.0.2_beta-12
Date: Sat, 27 Sep 2025 16:12:46 +0000
Message-ID: <446693.patch.bcd881808dee@nixpkgs.nixlore.dev>
In-Reply-To: <446693@nixpkgs.nixlore.dev>
References: <446693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446693/commits/bcd881808deeca61bef7a0881bde532aa3f7bd8e
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciijump/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/as/asciijump/package.nix

diff --git a/pkgs/by-name/as/asciijump/package.nix b/pkgs/by-name/as/asciijump/package.nix
new file mode 100644
index 000000000000..cb9659bbec29
--- /dev/null
+++ b/pkgs/by-name/as/asciijump/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  ctags,
+  fetchFromGitLab,
+  slang,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asciijump";
+  version = "1.0.2_beta-12";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "games-team";
+    repo = "asciijump";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-fD/5tWg/GzSfVYvUWsz1FHXhLx9ud0JRMkM9NhVePdA=";
+  };
+
+  patchPhase = ''
+    for file in $(cat debian/patches/series); do
+      echo "$file:"
+      patch -p1 < debian/patches/$file
+    done
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  NIX_CFLAGS_COMPILE = [ "-fsigned-char" ];
+
+  nativeBuildInputs = [ ctags ];
+  buildInputs = [ slang ];
+
+  postInstall = ''
+    rm -rf $out/var
+  '';
+
+  meta = {
+    description = "Small and funny ASCII-art game about ski jumping";
+    homepage = "https://salsa.debian.org/games-team/asciijump";
+    changelog = "https://salsa.debian.org/games-team/asciijump/-/blob/${finalAttrs.src.tag}/debian/changelog";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "asciijump";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
