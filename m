From: "majinghe" <devops008@sina.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustfs: init at 1.0.0-beta.3
Date: Thu, 21 May 2026 11:40:52 +0000
Message-ID: <522627.patch.aca073fd2c44@nixpkgs.nixlore.dev>
In-Reply-To: <522627@nixpkgs.nixlore.dev>
References: <522627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522627/commits/aca073fd2c44a12c875699c3ee0cd116c10ed027
X-GitHub-Login: majinghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustfs/package.nix

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
new file mode 100644
index 000000000000..9190ad61bece
--- /dev/null
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  openssl,
+  protobuf,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rustfs";
+  version = "1.0.0-beta.3";
+
+  src = fetchFromGitHub {
+    owner = "rustfs";
+    repo = "rustfs";
+    rev = version;
+    hash = "sha256-9IVXAuXfFSNM+1CMfI4OsBLYjH9fcTdXsqtpjhz2Jm0=";
+  };
+
+  cargoHash = "sha256-i6Hwr6y59CjNCm6ogO6VjVgcCtm5DrKaRMjh2h3T8zY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    protobuf
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  PROTOC = "${protobuf}/bin/protoc";
+  RUSTFLAGS = "--cfg tokio_unstable";
+
+  cargoBuildFlags = [
+    "--package"
+    "rustfs"
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A distributed object storage system written in Rust";
+    homepage = "https://github.com/rustfs/rustfs";
+    license = licenses.asl20;
+    maintainers = [ maintainers.majinghe ];
+    mainProgram = "rustfs";
+    platforms = platforms.unix;
+  };
+}
