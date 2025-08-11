From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feyngame: init at 3.0.0
Date: Mon, 11 Aug 2025 04:35:34 +0000
Message-ID: <432696.patch.d587dd97fef8@nixpkgs.nixlore.dev>
In-Reply-To: <432696@nixpkgs.nixlore.dev>
References: <432696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432696/commits/d587dd97fef82330ca0e5952c0ba43935b013597
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feyngame/package.nix | 60 ++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fe/feyngame/package.nix

diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
new file mode 100644
index 000000000000..3272bff07a0f
--- /dev/null
+++ b/pkgs/by-name/fe/feyngame/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  jdk,
+  jre,
+  desktop-file-utils,
+  git,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "feyngame";
+  version = "3.0.0";
+
+  src = fetchFromGitLab {
+    owner = "feyngame";
+    repo = "FeynGame";
+    tag = finalAttrs.version;
+    leaveDotGit = true; # the build script uses git log to find last commit date
+    hash = "sha256-PhdspIr0Lnuv4e8bjMEAXnVDK1YVlrI5XI+rP9qXNQ0=";
+  };
+
+  postPatch = ''
+    patchShebangs buildfile
+    substituteInPlace buildfile \
+      --replace-fail '$Prefix/bin/feyngame %U' 'feyngame %U' \
+      --replace-fail '$Prefix/share/pixmaps/fglogo.png' 'fglogo'
+  '';
+
+  # The build script includes both building and installing steps.
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    OSTYPE=${if stdenvNoCC.hostPlatform.isDarwin then "darwin" else "linux-gnu"} ./buildfile -i "$out"
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    git
+    jdk
+    desktop-file-utils
+  ];
+  buildInputs = [ jre ];
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Java-based graphical tool for drawing Feynman diagrams";
+    homepage = "https://gitlab.com/feyngame/FeynGame";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = jre.meta.platforms;
+    mainProgram = "feyngame";
+  };
+})
