From: "Nettika" <nettika@leaf.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuseftp: init at 0.1.0
Date: Tue, 03 Mar 2026 19:06:58 +0000
Message-ID: <496301.patch.c5c379a275f6@nixpkgs.nixlore.dev>
In-Reply-To: <496301@nixpkgs.nixlore.dev>
References: <496301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496301/commits/c5c379a275f680d5d19a531ed62a98d0815fe898
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuseftp/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuseftp/package.nix

diff --git a/pkgs/by-name/fu/fuseftp/package.nix b/pkgs/by-name/fu/fuseftp/package.nix
new file mode 100644
index 000000000000..6e94a8ce6dae
--- /dev/null
+++ b/pkgs/by-name/fu/fuseftp/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  makeBinaryWrapper,
+  installShellFiles,
+  fuse,
+  openssl,
+  pkg-config,
+  fetchFromCodeberg,
+  nix-update-script,
+  tlsSupport ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fuseftp";
+  version = "0.1.0";
+
+  src = fetchFromCodeberg {
+    owner = "nettika";
+    repo = "fuseftp";
+    tag = finalAttrs.version;
+    hash = "sha256-e2OgiB+g4d8c3mlTi9xVQgyYw62RGfR725C2QYxVgs8=";
+  };
+
+  cargoHash = "sha256-fByvf6ypfkWDTZoXxCF8ovsDN9CggNTblV3rYq4dKu4=";
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional tlsSupport "tls";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    installShellFiles
+  ]
+  ++ lib.optional tlsSupport pkg-config;
+
+  buildInputs = lib.optional tlsSupport openssl;
+
+  postInstall = ''
+    wrapProgram $out/bin/mount_fuse_ftp --prefix PATH : $out/bin
+    ln -s $out/bin/mount_fuse_ftp $out/bin/mount.fuse.ftp
+    installManPage man/fuseftp.1 man/mount.fuse.ftp.8
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    inherit (fuse.meta) platforms;
+    description = "Mount FTP servers as local filesystems";
+    homepage = "https://codeberg.org/nettika/fuseftp";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ nettika ];
+    mainProgram = "fuseftp";
+  };
+})
