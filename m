From: "mimvoid" <mimvoid@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arttime: init at 2.5.0
Date: Sat, 23 Aug 2025 01:42:45 +0000
Message-ID: <436041.patch.51985e28197e@nixpkgs.nixlore.dev>
In-Reply-To: <436041@nixpkgs.nixlore.dev>
References: <436041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436041/commits/51985e28197ee236f46e9af736085bfce22037e5
X-GitHub-Login: mimvoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arttime/package.nix | 109 ++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/ar/arttime/package.nix

diff --git a/pkgs/by-name/ar/arttime/package.nix b/pkgs/by-name/ar/arttime/package.nix
new file mode 100644
index 000000000000..fe447b3a0765
--- /dev/null
+++ b/pkgs/by-name/ar/arttime/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installShellFiles,
+  patchRcPathBash,
+  makeWrapper,
+  zsh,
+  coreutils,
+  gnused,
+  tzdata,
+  diffutils,
+  less,
+
+  # Optional dependencies
+  withLibnotify ? true,
+  withVorbistools ? true,
+  withFzf ? true,
+
+  libnotify,
+  vorbis-tools,
+  fzf,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "arttime";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "poetaman";
+    repo = "arttime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T2kIrmbmewOxXF//TFsAWYPAuH2a338coL3FWFXTxHM=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    patchRcPathBash
+    makeWrapper
+  ];
+
+  dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -a bin $out
+    cp -a share/arttime $out/share
+
+    runHook postInstall
+  '';
+
+  postInstall =
+    let
+      runtimeDependencies = [
+        gnused
+        diffutils
+        less
+      ]
+      ++ lib.optionals withLibnotify [ libnotify ]
+      ++ lib.optionals withVorbistools [ vorbis-tools ]
+      ++ lib.optionals withFzf [ fzf ];
+    in
+    ''
+      installManPage share/man/man1/*
+
+      installShellCompletion --zsh --name _artprint share/zsh/functions/_artprint
+      installShellCompletion --zsh --name _arttime share/zsh/functions/_arttime
+
+      substituteInPlace $out/share/arttime/src/arttime.zsh \
+        --replace-warn "/bin/stty" "${lib.getExe' coreutils "stty"}" \
+        --replace-warn "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo" \
+        --replace-warn "W: make $etclocaltime" \
+          "W: set time.timeZone in your NixOS configuration or make $etclocaltime"
+
+      patchRcPathBash $out/share/arttime/src/arttime.zsh ${lib.makeBinPath runtimeDependencies}
+
+      wrapProgram $out/bin/arttime \
+        --set-default TZDIR ${tzdata}/share/zoneinfo \
+        --suffix PATH : ${lib.makeBinPath [ zsh ]}
+
+      wrapProgram $out/bin/artprint \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            zsh
+            gnused
+          ]
+        }
+    '';
+
+  meta = {
+    description = "Clock, timer, time manager and ASCII text-art viewer for the terminal";
+    longDescription = ''
+      Beauty of text art meets the functionality of a feature-rich clock/timer/pattern-based
+      time manager. Arttime brings curated text art to otherwise artless terminal emulators
+      of starving developers and other users who can use the terminal. (Arttime CFLAv1 GPLv3)
+    '';
+    homepage = "https://github.com/poetaman/arttime";
+    license = with lib.licenses; [
+      gpl3Only
+      unfreeRedistributable
+    ];
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.mimvoid ];
+  };
+})
