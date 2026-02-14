From: "basicallygit" <91993321+basicallygit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nacrypt: init as 1.2.1
Date: Sat, 14 Feb 2026 03:45:08 +0000
Message-ID: <490286.patch.709f29ec356b@nixpkgs.nixlore.dev>
In-Reply-To: <490286@nixpkgs.nixlore.dev>
References: <490286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490286/commits/709f29ec356b223b75acd25fb9ed97d714898f37
X-GitHub-Login: basicallygit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nacrypt/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/na/nacrypt/package.nix

diff --git a/pkgs/by-name/na/nacrypt/package.nix b/pkgs/by-name/na/nacrypt/package.nix
new file mode 100644
index 000000000000..67d7a84d4420
--- /dev/null
+++ b/pkgs/by-name/na/nacrypt/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  buildPackages,
+  libsodium,
+  libseccomp,
+  libcap,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "nacrypt";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "basicallygit";
+    repo = "nacrypt";
+    tag = finalAttrs.version;
+    hash = "sha256-wR+41Ev7LFaSIEuJckJbiFPj57WeiE1xhcB1/k1ktyU=";
+  };
+
+  nativeBuildInputs = [
+    buildPackages.bash
+    buildPackages.clang-tools
+  ];
+
+  buildInputs = [
+    libsodium
+    libseccomp
+    libcap
+  ];
+
+  postPatch = ''
+    chmod +x format.sh
+    patchShebangs format.sh
+  '';
+
+  # Allow sandbox fail for systems without unprivileged usernamespaces enabled
+  makeFlags = [
+    "CLANG_CFI=y"
+    "TIGHTENED_SANDBOX=y"
+    "ALLOW_SANDBOX_FAIL=y"
+  ];
+
+  doCheck = true;
+  checkTarget = "test";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 nacrypt $out/bin/nacrypt
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple and secure file encryption utility";
+    homepage = "https://github.com/basicallygit/nacrypt";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ basicallygit ];
+    mainProgram = "nacrypt";
+  };
+})
