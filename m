From: "DeveloperC" <DeveloperC@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsh-simple-abbreviations: init at v1.1.0
Date: Fri, 01 May 2026 21:48:24 +0000
Message-ID: <515631.patch.c6a6f953b6db@nixpkgs.nixlore.dev>
In-Reply-To: <515631@nixpkgs.nixlore.dev>
References: <515631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515631/commits/c6a6f953b6db0e5331329fb62231059ffebe4da4
X-GitHub-Login: DeveloperC286
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zs/zsh-simple-abbreviations/package.nix   | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-simple-abbreviations/package.nix

diff --git a/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix b/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
new file mode 100644
index 000000000000..4ac019ea4079
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zsh-simple-abbreviations";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "DeveloperC286";
+    repo = "zsh-simple-abbreviations";
+    rev = "v${finalAttrs.version}";
+    sha256 = "15vax5nl90yw1wi1s31j0hi6f5j09v9gqkgszzhl764r1c0s47rr";
+  };
+
+  strictDeps = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm644 zsh-simple-abbreviations.zsh "$out/share/${finalAttrs.pname}/${finalAttrs.pname}.zsh"
+    mkdir -p "$out/share/${finalAttrs.pname}"
+    cp -R src "$out/share/${finalAttrs.pname}/"
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "A simple manager for abbreviations in Z shell (Zsh).";
+    homepage = "https://github.com/DeveloperC286/zsh-simple-abbreviations";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      DeveloperC286
+    ];
+  };
+})
