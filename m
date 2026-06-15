From: "Duckii92" <duckii21.01.1991@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evilginx2: init at 3.3.0
Date: Mon, 15 Jun 2026 02:57:49 +0000
Message-ID: <531851.patch.a3b48b5c0c78@nixpkgs.nixlore.dev>
In-Reply-To: <531851@nixpkgs.nixlore.dev>
References: <531851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531851/commits/a3b48b5c0c7865a591fa693aac54179530f185bf
X-GitHub-Login: Duckii92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evilginx2/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ev/evilginx2/package.nix

diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
new file mode 100644
index 000000000000..e182f9915d22
--- /dev/null
+++ b/pkgs/by-name/ev/evilginx2/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "evilginx2";
+  version = "3.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kgretzky";
+    repo = "evilginx2";
+    tag = "v${finalAttrs.version}";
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
+    homepage = "https://github.com/kgretzky/evilginx2";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ Duckii92 ];
+    platforms = platforms.linux;
+  };
+})
