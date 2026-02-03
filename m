From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmc: init at 1.2.2
Date: Tue, 03 Feb 2026 04:42:22 +0000
Message-ID: <486472.patch.4e3804263b24@nixpkgs.nixlore.dev>
In-Reply-To: <486472@nixpkgs.nixlore.dev>
References: <486472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486472/commits/4e3804263b244c7696c772fc068caa91e9c558cc
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmc/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmc/package.nix

diff --git a/pkgs/by-name/cm/cmc/package.nix b/pkgs/by-name/cm/cmc/package.nix
new file mode 100644
index 000000000000..07e0370365d0
--- /dev/null
+++ b/pkgs/by-name/cm/cmc/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  openssh,
+  procps,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cmc";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "TimidRobot";
+    repo = "cmc";
+    tag = finalAttrs.version;
+    hash = "sha256-BJYXXyj3RmmKG6pficPbsqhDmBwcrHlvQhEK5Ptv1qo=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp cmc $out/bin/cmc
+    wrapProgram $out/bin/cmc \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          openssh
+          procps
+        ]
+      }
+  '';
+  meta = {
+    homepage = "https://github.com/TimidRobot/cmc";
+    description = "Manages SSH ControlMaster sessions";
+    mainProgram = "cmc";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ chordtoll ];
+    platforms = lib.platforms.all;
+  };
+})
