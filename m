From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zcf: init at 3.4.2
Date: Fri, 14 Nov 2025 05:40:39 +0000
Message-ID: <461468.patch.9360812147e7@nixpkgs.nixlore.dev>
In-Reply-To: <461468@nixpkgs.nixlore.dev>
References: <461468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461468/commits/9360812147e7d9a92bba5bfa1e0616c43da1875f
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zcf/package.nix | 76 +++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/zc/zcf/package.nix

diff --git a/pkgs/by-name/zc/zcf/package.nix b/pkgs/by-name/zc/zcf/package.nix
new file mode 100644
index 000000000000..e8948a82715d
--- /dev/null
+++ b/pkgs/by-name/zc/zcf/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zcf";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "UfoMiao";
+    repo = "zcf";
+    rev = "9093db33ed363f6f74c7418cf5907ff721278bc3";
+    hash = "sha256-wOiMPkf9FRGZvp8qBh4SVSvQANA0Ome+0t9KNxjfkDM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-Zxyi4QcXT63++AXdmWfRO897ErbemZVDPCK3L9COuzk=";
+  };
+
+  # Build phase - use unbuild to compile TypeScript
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  # Install phase
+  installPhase = ''
+    runHook preInstall
+
+    # Create the standard Node.js package structure
+    mkdir -p $out/lib/node_modules/zcf
+    mkdir -p $out/bin
+
+    # Copy all necessary files
+    cp -r dist bin templates package.json $out/lib/node_modules/zcf/
+
+    # Copy node_modules but exclude broken symlinks
+    cp -r node_modules $out/lib/node_modules/zcf/
+
+    # Remove broken symlink to docs directory
+    rm -f $out/lib/node_modules/zcf/node_modules/.pnpm/node_modules/@zcf/docs
+
+    # Create symlink for the binary
+    ln -s $out/lib/node_modules/zcf/bin/zcf.mjs $out/bin/zcf
+
+    runHook postInstall
+  '';
+
+  # Fix up shebangs and permissions
+  postFixup = ''
+    chmod +x $out/lib/node_modules/zcf/bin/zcf.mjs $out/bin/zcf
+    patchShebangs $out/lib/node_modules/zcf/bin/zcf.mjs $out/bin/zcf
+  '';
+
+  # Meta information
+  meta = {
+    description = "Zero-Config Code Flow - One-click configuration tool for Code Cli";
+    homepage = "https://github.com/UfoMiao/zcf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luochen1990 ];
+    mainProgram = "zcf";
+    platforms = lib.platforms.all;
+  };
+})
