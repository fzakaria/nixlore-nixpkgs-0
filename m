From: "Ricky Lopez" <ricky.lopez@flyzipline.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noTunes: init at 3.5
Date: Tue, 09 Dec 2025 00:45:14 +0000
Message-ID: <469135.patch.89b75ea1d74a@nixpkgs.nixlore.dev>
In-Reply-To: <469135@nixpkgs.nixlore.dev>
References: <469135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469135/commits/89b75ea1d74a1b9bc1e27df3282b3c0297762e84
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notunes/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/notunes/package.nix

diff --git a/pkgs/by-name/no/notunes/package.nix b/pkgs/by-name/no/notunes/package.nix
new file mode 100644
index 000000000000..d89141fd5663
--- /dev/null
+++ b/pkgs/by-name/no/notunes/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "noTunes";
+  version = "3.5";
+
+  src = fetchurl {
+    url = "https://github.com/tombonez/noTunes/releases/download/v${finalAttrs.version}/noTunes-${finalAttrs.version}.zip";
+    hash = "sha256-B4Nc+fO/MU0R8uvlKAcqIA/6LVXzjeWQhZecLUduo9U=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Simple macOS application that will prevent iTunes or Apple Music from launching.";
+    homepage = "https://github.com/tombonez/noTunes";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rickyelopez ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
