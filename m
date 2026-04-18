From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/72] vhost-device-vsock: init at 0.3.0
Date: Sat, 18 Apr 2026 10:51:56 +0000
Message-ID: <511133.patch.1087cdd48b9d@nixpkgs.nixlore.dev>
In-Reply-To: <511133@nixpkgs.nixlore.dev>
References: <511133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511133/commits/1087cdd48b9db8c26e875c1bd9488a5f78aa649e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vh/vhost-device-vsock/package.nix | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/vh/vhost-device-vsock/package.nix

diff --git a/pkgs/by-name/vh/vhost-device-vsock/package.nix b/pkgs/by-name/vh/vhost-device-vsock/package.nix
new file mode 100644
index 000000000000..ef717a777d26
--- /dev/null
+++ b/pkgs/by-name/vh/vhost-device-vsock/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vhost-device-vsock";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rust-vmm";
+    repo = "vhost-device";
+    tag = "vhost-device-vsock-v${finalAttrs.version}";
+    hash = "sha256-g+u6WBJtizIgQwC0kkWdAcTiYCM1zMI4YBLVRU4MOrs=";
+  };
+
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  cargoBuildFlags = "-p vhost-device-vsock";
+  cargoTestFlags = "-p vhost-device-vsock";
+  cargoHash = "sha256-mtORRCY/TNeIEgRCQ1ZbjpsykteRm2FHRveKaQxD/Pw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage vhost-device-vsock/*.1
+  '';
+
+  meta = {
+    homepage = "https://github.com/rust-vmm/vhost-device/blob/main/vhost-device-vsock/README.md";
+    maintainers = with lib.maintainers; [ ma27 ];
+    license = with lib.licenses; [
+      asl20
+      bsd3
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
