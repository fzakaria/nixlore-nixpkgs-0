From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell-colorize: init at 0-unstable-2026-01-19
Date: Wed, 25 Mar 2026 03:13:11 +0000
Message-ID: <503237.patch.19eccb2cf839@nixpkgs.nixlore.dev>
In-Reply-To: <503237@nixpkgs.nixlore.dev>
References: <503237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503237/commits/19eccb2cf8394217179a8bb5dd293e0628ca5092
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell-colorize/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/hu/hunspell-colorize/package.nix

diff --git a/pkgs/by-name/hu/hunspell-colorize/package.nix b/pkgs/by-name/hu/hunspell-colorize/package.nix
new file mode 100644
index 000000000000..940aa21ac8e6
--- /dev/null
+++ b/pkgs/by-name/hu/hunspell-colorize/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  hunspell,
+  hunspellDicts,
+  less,
+  lib,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hunspell-colorize";
+  version = "0-unstable-2026-01-19";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "torvalds";
+    repo = "HunspellColorize";
+    rev = "87c358bfc99454490f1ef3afcb9ecf7590a9367e";
+    hash = "sha256-Tqb9b/1k8AhaaqHVB/4Jrs4os9hilJ2Rgt71tukuPp4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ hunspell ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail pkg-config '$(PKG_CONFIG)'
+    substituteInPlace huncolor.c \
+      --replace-fail /usr/share/hunspell ${hunspellDicts.en_US}/share/hunspell \
+      --replace-fail '"less"' '"${lib.getExe less}"'
+  '';
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D huncolor "$out"/bin/${finalAttrs.meta.mainProgram}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Wrapper around less that highlights misspelled words using Hunspell";
+    homepage = "https://github.com/torvalds/HunspellColorize";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "huncolor";
+    platforms = lib.platforms.unix;
+  };
+})
