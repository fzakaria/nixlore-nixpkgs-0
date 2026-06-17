From: "Duckii92" <duckii21.01.1991@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add files via upload
Date: Wed, 17 Jun 2026 10:15:52 +0000
Message-ID: <532607.patch.7a89f616d6ba@nixpkgs.nixlore.dev>
In-Reply-To: <532607@nixpkgs.nixlore.dev>
References: <532607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532607/commits/7a89f616d6babd68d0a592327e31813a08f5133f
X-GitHub-Login: Duckii92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/package.nix | 45 +++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ev/package.nix

diff --git a/pkgs/by-name/ev/package.nix b/pkgs/by-name/ev/package.nix
new file mode 100644
index 000000000000..8268cf4861fb
--- /dev/null
+++ b/pkgs/by-name/ev/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+buildGoModule rec {
+  pname = "evilginx2";
+  version = "3.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kgretzky";
+    repo = "evilginx2";
+    rev = "v${version}";
+    # Sử dụng mã hash chính xác bạn vừa cung cấp
+    hash = "sha256-/UQgoT/AO3TpkV5VF5ybVdVSJHLwX2d9k5w579sWEUE=";
+  };
+
+  # Vì bạn chưa cung cấp vendorHash của Go dependencies,
+  # dòng này tạm để fakeHash để Nix tải các gói Go về và tạo module bọc sau.
+  vendorHash = null;
+
+  # Thêm công cụ tạo shortcut/wrapper script của Nix
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    # 1. Tạo thư mục share để lưu trữ các phishlets gốc đi kèm mã nguồn
+    mkdir -p $out/share/evilginx
+    cp -r phishlets $out/share/evilginx/
+
+    # 2. Tạo wrapper script tự động chèn tham số đường dẫn phishlets mặc định
+    wrapProgram $out/bin/evilginx2 \
+      --add-flags "-p $out/share/evilginx/phishlets"
+  '';
+
+  meta = with lib; {
+    description = "Standalone man-in-the-middle attack framework";
+    homepage = "https://github.com";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+  };
+}
