From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] leechcore: init at v2.23
Date: Wed, 07 Oct 2026 16:42:47 +0000
Message-ID: <571412.patch.f00f37b2e5c4@nixpkgs.nixlore.dev>
In-Reply-To: <571412@nixpkgs.nixlore.dev>
References: <571412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571412/commits/f00f37b2e5c444f9238d7227cf36471fb2259270
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leechcore/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/le/leechcore/package.nix

diff --git a/pkgs/by-name/le/leechcore/package.nix b/pkgs/by-name/le/leechcore/package.nix
new file mode 100644
index 000000000000..10f3b61bbaa2
--- /dev/null
+++ b/pkgs/by-name/le/leechcore/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libusb1,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "leechcore";
+  version = "2.23";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ufrisk";
+    repo = "leechcore";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gA/sN4Z8r91aE9WZABwSH6qxlyOMDLYEBTXjYVG5joE=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libusb1
+    python3
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    make -C leechcore
+    make -C leechcorepyc
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 files/leechcore.so -t "$out/lib"
+    install -Dm644 leechcore/leechcore.h -t "$out/include"
+    install -Dm755 files/leechcorepyc.so -t "$out/lib"
+    install -Dm644 leechcorepyc/leechcorepyc.h -t "$out/include"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Physical memory acquisition library";
+    homepage = "https://github.com/ufrisk/LeechCore/";
+    changelog = "https://github.com/ufrisk/LeechCore/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
