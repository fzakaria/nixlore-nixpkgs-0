From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sit: init at 0-unstable-2026-01-05
Date: Thu, 08 Jan 2026 04:00:05 +0000
Message-ID: <477964.patch.dda906eeafd8@nixpkgs.nixlore.dev>
In-Reply-To: <477964@nixpkgs.nixlore.dev>
References: <477964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477964/commits/dda906eeafd8ce38254f0be021af6489c6a47ab2
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/si/sit/package.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/si/sit/package.nix

diff --git a/pkgs/by-name/si/sit/package.nix b/pkgs/by-name/si/sit/package.nix
new file mode 100644
index 000000000000..663d124e49bb
--- /dev/null
+++ b/pkgs/by-name/si/sit/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "sit";
+  version = "0-unstable-2026-01-05";
+
+  src = fetchFromGitHub {
+    owner = "thecloudexpanse";
+    repo = "sit";
+    rev = "8e3d6416c2b61db99c74e8f1224431dc33a50a34";
+    hash = "sha256-uaeHntgvuyeRKJR7BmHtXdM+70xfdrd4WPQagXkWV/Q=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sit $out/bin/sit
+    install -Dm755 macbinfilt $out/bin/macbinfilt
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Create StuffIt archives on Unix systems";
+    homepage = "https://github.com/thecloudexpanse/sit";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "sit";
+    platforms = lib.platforms.unix;
+  };
+}
