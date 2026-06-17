From: "Duckii92" <duckii21.01.1991@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Delete pkgs/by-name/ev/package.nix
Date: Wed, 17 Jun 2026 10:15:53 +0000
Message-ID: <532607.patch.d324ab5bd758@nixpkgs.nixlore.dev>
In-Reply-To: <532607@nixpkgs.nixlore.dev>
References: <532607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532607/commits/d324ab5bd758c8097baa1bd8d9da1b21b94c5460
X-GitHub-Login: Duckii92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/package.nix | 45 -------------------------------------
 1 file changed, 45 deletions(-)
 delete mode 100644 pkgs/by-name/ev/package.nix

diff --git a/pkgs/by-name/ev/package.nix b/pkgs/by-name/ev/package.nix
deleted file mode 100644
index 8268cf4861fb..000000000000
--- a/pkgs/by-name/ev/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-}:
-
-buildGoModule rec {
-  pname = "evilginx2";
-  version = "3.3.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "kgretzky";
-    repo = "evilginx2";
-    rev = "v${version}";
-    # Sử dụng mã hash chính xác bạn vừa cung cấp
-    hash = "sha256-/UQgoT/AO3TpkV5VF5ybVdVSJHLwX2d9k5w579sWEUE=";
-  };
-
-  # Vì bạn chưa cung cấp vendorHash của Go dependencies,
-  # dòng này tạm để fakeHash để Nix tải các gói Go về và tạo module bọc sau.
-  vendorHash = null;
-
-  # Thêm công cụ tạo shortcut/wrapper script của Nix
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    # 1. Tạo thư mục share để lưu trữ các phishlets gốc đi kèm mã nguồn
-    mkdir -p $out/share/evilginx
-    cp -r phishlets $out/share/evilginx/
-
-    # 2. Tạo wrapper script tự động chèn tham số đường dẫn phishlets mặc định
-    wrapProgram $out/bin/evilginx2 \
-      --add-flags "-p $out/share/evilginx/phishlets"
-  '';
-
-  meta = with lib; {
-    description = "Standalone man-in-the-middle attack framework";
-    homepage = "https://github.com";
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-  };
-}
