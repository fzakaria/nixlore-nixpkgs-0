From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 14:51:20 +0000
Message-ID: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684/commits/e4a2bc9fa778bcf4a317041d9a54c37a791bb25c
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ostui/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/os/ostui/package.nix

diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
new file mode 100644
index 000000000000..178be739e526
--- /dev/null
+++ b/pkgs/by-name/os/ostui/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromSourcehut,
+  pkg-config,
+  mpv-unwrapped,
+  stdenv,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ostui";
+  version = "1.0.4";
+
+  src = fetchFromSourcehut {
+    owner = "~ser";
+    repo = "ostui";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-efX19jkJnXyO4iuY2EZqhtLJZ7R/Q2JQZf72gyLgY8k=";
+  };
+
+  vendorHash = "sha256-Vmjd0bbeR9+PZCjh1cczE5MWeH5PDVE6obJLmV0wCLQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mpv-unwrapped
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  env = {
+    CGO_ENABLED = "1";
+  };
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    homepage = "https://git.sr.ht/~ser/ostui";
+    description = "Terminal client for *sonic music servers, inspired by ncmpcpp and musickube";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "ostui";
+    maintainers = with lib.maintainers; [ m0streng0 ];
+  };
+})
