From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextvi: init at 2.1
Date: Sun, 02 Nov 2025 19:00:32 +0000
Message-ID: <457879.patch.d8486c1e5242@nixpkgs.nixlore.dev>
In-Reply-To: <457879@nixpkgs.nixlore.dev>
References: <457879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457879/commits/d8486c1e524235d86cdadd080d82e73a6fa52e12
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextvi/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextvi/package.nix

diff --git a/pkgs/by-name/ne/nextvi/package.nix b/pkgs/by-name/ne/nextvi/package.nix
new file mode 100644
index 000000000000..237c507bb622
--- /dev/null
+++ b/pkgs/by-name/ne/nextvi/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nextvi";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "kyx0r";
+    repo = "nextvi";
+    tag = finalAttrs.version;
+    hash = "sha256-FBUcmCkGOf7HVLkZqHWxHxS0qhz5t9VwbWb0VOGnb28=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    sh ./cbuild.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    PREFIX=$out sh ./cbuild.sh install
+
+    mv $out/bin/{vi,nextvi}
+    installManPage --name nextvi.1 vi.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Next version of neatvi (a small vi/ex editor)";
+    homepage = "https://github.com/kyx0r/nextvi";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.sikmir ];
+    mainProgram = "nextvi";
+  };
+})
