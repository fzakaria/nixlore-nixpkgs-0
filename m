From: "ximimoments" <katifetchs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katifetch: init at 13.1
Date: Fri, 04 Dec 2026 17:29:40 +0000
Message-ID: <597580.patch.fd99fa7d7be2@nixpkgs.nixlore.dev>
In-Reply-To: <597580@nixpkgs.nixlore.dev>
References: <597580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597580/commits/fd99fa7d7be200822e1c86103ed8b46ed89200d1
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ka/katifetch/package.nix

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
new file mode 100644
index 000000000000..40f4d7e5da16
--- /dev/null
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  coreutils,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "katifetch";
+  version = "13.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ximimoments";
+    repo = "katifetch";
+    rev = version;
+    hash = "sha256-/k+bF76sr/OSGlr0m/li4VinQNU4mZsmEv8AhMTNivg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    bash
+    coreutils
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/katifetch $out/bin
+
+    cp katifetch.sh $out/share/katifetch/
+    cp -r themes assets $out/share/katifetch/
+    chmod +x $out/share/katifetch/katifetch.sh
+    chmod +x $out/share/katifetch/assets/kaka.sh
+
+    makeWrapper $out/share/katifetch/katifetch.sh $out/bin/katifetch \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Customizable system information tool inspired by Neofetch";
+    homepage = "https://github.com/ximimoments/katifetch";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "katifetch";
+  };
+}
