From: "Khitboksy" <codydbug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] img2key: init at 2.0.0x
Date: Wed, 29 Jul 2026 02:54:45 +0000
Message-ID: <546935.patch.29d5a025f010@nixpkgs.nixlore.dev>
In-Reply-To: <546935@nixpkgs.nixlore.dev>
References: <546935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546935/commits/29d5a025f010b9a38550ec1686a9ab09e614ce5d
X-GitHub-Login: Khitboksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img2key/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/im/img2key/package.nix

diff --git a/pkgs/by-name/im/img2key/package.nix b/pkgs/by-name/im/img2key/package.nix
new file mode 100644
index 000000000000..1189ac7c342b
--- /dev/null
+++ b/pkgs/by-name/im/img2key/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  bun,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "img2key";
+  version = "2.0.0x";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Khitboksy";
+    repo = "img2key";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D00eDU32/W3uE7SU3ASowZvtm52jS14+Rjd46GwyLHk=";
+  };
+
+  nativeBuildInputs = [
+    bun
+    writableTmpDirAsHomeHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    bun build --compile --target=bun --outfile=img2key ./src/main.ts
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 img2key $out/bin/img2key
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+  dontStrip = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Derive deterministic passwords from images";
+    homepage = "https://github.com/Khitboksy/img2key";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "img2key";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ khitboksy ];
+  };
+})
