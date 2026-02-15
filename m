From: "kmogged" <22965352+kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidfactory2: init at 20231002 Adds initial package for the cross-platform tracker for Commodore 64 music (https://blog.chordian.net/sf2/)
Date: Sun, 15 Feb 2026 04:24:58 +0000
Message-ID: <490565.patch.0f1ce25bf021@nixpkgs.nixlore.dev>
In-Reply-To: <490565@nixpkgs.nixlore.dev>
References: <490565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490565/commits/0f1ce25bf021472a1902c19e22c0a33a020b70ea
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidfactory2/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/si/sidfactory2/package.nix

diff --git a/pkgs/by-name/si/sidfactory2/package.nix b/pkgs/by-name/si/sidfactory2/package.nix
new file mode 100644
index 000000000000..c3ca37abef62
--- /dev/null
+++ b/pkgs/by-name/si/sidfactory2/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+}:
+
+stdenv.mkDerivation {
+  pname = "sidfactory2";
+  version = "20231002";
+
+  src = fetchFromGitHub {
+    owner = "Chordian";
+    repo = "sidfactory2";
+    rev = "e06dce7a113d52a5dcc2469ed1dcc4144cba6045";
+    hash = "sha256-Kg+LbWXcUIW/WUnRwCQSEhEs78u1aMpVsR8b2Y0as4E=";
+  };
+
+  buildInputs = [
+    SDL2
+  ];
+
+  buildPhase = ''
+    make dist
+  '';
+
+  installPhase = ''
+
+    ARTIFACT_DIR=$(find artifacts -type d -name "SIDFactoryII_*" | head -n 1)
+
+    cd "$ARTIFACT_DIR" || {
+      echo "Error: Could not find build artifacts directory 'SIDFactoryII_*' inside 'artifacts/'"
+      exit 1
+    }
+
+    install -D -m 555 SIDFactoryII $out/bin/sidfactory2
+    install -d $out/bin/overlay
+    find drivers -type f -exec install -m 444 -D {} $out/bin/{} \;
+
+  '';
+
+  meta = with lib; {
+    description = "SID Factory II - A cross-platform tracker for Commodore 64 music";
+    homepage = "https://blog.chordian.net/sf2/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ kmogged ];
+    platforms = platforms.linux;
+    mainProgram = "sidfactory2";
+  };
+}
