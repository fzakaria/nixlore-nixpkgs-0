From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargotom: init at 2.3.13
Date: Thu, 18 Dec 2025 21:24:24 +0000
Message-ID: <472182.patch.2aa62b005f58@nixpkgs.nixlore.dev>
In-Reply-To: <472182@nixpkgs.nixlore.dev>
References: <472182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472182/commits/2aa62b005f587e8363f50d8d3b2998913994db4a
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargotom/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargotom/package.nix

diff --git a/pkgs/by-name/ca/cargotom/package.nix b/pkgs/by-name/ca/cargotom/package.nix
new file mode 100644
index 000000000000..68c63488a9f3
--- /dev/null
+++ b/pkgs/by-name/ca/cargotom/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargotom";
+  version = "2.3.13";
+
+  src = fetchFromGitHub {
+    owner = "frederik-uni";
+    repo = "cargotom";
+    # first commit with mit license
+    # todo: use tag = finalAttrs.version after next release
+    rev = "c55177d35cb6db05a52f4af6bf6836fd2f99035f";
+    hash = "sha256-v9Fb7y9Oa7zpWYUXw9ltFLuMZOhrrt77cDj3/KUMWVs=";
+  };
+
+  cargoHash = "sha256-vEU6Y6bafP3y76l1xCj25BUfbEcGdxnARauz2o/jiE0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  # html2md sets crate-type = ["rlib", "dylib", "staticlib"]
+  # this causes cargo to also create .so file which links to rustc
+  # this causes nix to add rustc to closure bumping its size to 1.5G
+  #
+  # see https://gitlab.com/Kanedias/html2md/-/blob/master/Cargo.toml
+  postInstall = ''
+    rm $out/lib/libhtml2md.so
+    rmdir $out/lib
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo.toml LSP";
+    homepage = "https://github.com/frederik-uni/cargotom";
+    changelog = "https://github.com/frederik-uni/cargotom/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ istudyatuni ];
+  };
+})
