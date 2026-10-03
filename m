From: "lylythechosenone" <code@lysandermealy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xcode-build-server: init at 1.3.0
Date: Sat, 03 Oct 2026 18:31:23 +0000
Message-ID: <569921.patch.28d46bff0bc2@nixpkgs.nixlore.dev>
In-Reply-To: <569921@nixpkgs.nixlore.dev>
References: <569921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569921/commits/28d46bff0bc2238c613afa7689443f3a5da17d75
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 10 ++++
 .../by-name/xc/xcode-build-server/package.nix | 51 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcode-build-server/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 11a9fb02773b..932506a58dbc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17453,6 +17453,16 @@
       }
     ];
   };
+  lylythechosenone = {
+    name = "Lysander Prieto-Mealy";
+    github = "lylythechosenone";
+    githubId = 19551513;
+    keys = [
+      {
+        fingerprint = "865F A492 A4E4 0CE7 1391  9288 1002 0604 1679 33D4";
+      }
+    ];
+  };
   lyn = {
     name = "Lyn";
     matrix = "@lynatic:catgirl.cloud";
diff --git a/pkgs/by-name/xc/xcode-build-server/package.nix b/pkgs/by-name/xc/xcode-build-server/package.nix
new file mode 100644
index 000000000000..d5d9c4aee030
--- /dev/null
+++ b/pkgs/by-name/xc/xcode-build-server/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenvNoCC,
+  python3,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xcode-build-server";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "SolaWing";
+    repo = "xcode-build-server";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AUGDoMeW/FSMJLG7uR580cMpytYQBFV2PXE3LBNaiFQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ (python3.withPackages (_: [ ])) ];
+
+  dontPatchShebangs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/libexec/xcode-build-server
+    cp -r * $out/libexec/xcode-build-server
+
+    # The main binary has a shebang that needs patching. Nothing else has a
+    # shebang, except xcode/build.js, whose shebang has to remain as is (it
+    # points to osascript, which can't be packaged in nix).
+    patchShebangs --host $out/libexec/xcode-build-server/xcode-build-server
+
+    makeWrapper $out/libexec/xcode-build-server/xcode-build-server $out/bin/xcode-build-server \
+      --prefix PATH : ${lib.makeBinPath [ python3 ]}:/usr/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Build server protocol implementation for integrating Xcode with sourcekit-lsp";
+    homepage = "https://github.com/SolaWing/xcode-build-server";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ lylythechosenone ];
+    mainProgram = "xcode-build-server";
+  };
+})
