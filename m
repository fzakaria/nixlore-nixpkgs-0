From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yatto: init at 0.18.1
Date: Sun, 28 Sep 2025 23:27:11 +0000
Message-ID: <447026.patch.a1f5841e583d@nixpkgs.nixlore.dev>
In-Reply-To: <447026@nixpkgs.nixlore.dev>
References: <447026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447026/commits/a1f5841e583de97aa9c65f679848d34400e3ce31
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>

fix: formatting

Signed-off-by: gwg313 <gwg313@pm.me>

Update pkgs/by-name/ya/yatto/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/ya/yatto/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/ya/yatto/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/ya/yatto/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

update

Signed-off-by: gwg313 <gwg313@pm.me>

update

Signed-off-by: gwg313 <gwg313@pm.me>

Update package.nix

update hash

Signed-off-by: gwg313 <gwg313@pm.me>

format

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/ya/yatto/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ya/yatto/package.nix

diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
new file mode 100644
index 000000000000..4ce3cba28c97
--- /dev/null
+++ b/pkgs/by-name/ya/yatto/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "yatto";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "handlebargh";
+    repo = "yatto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GI/Q9lI6SqIOSYi5shMKlgegS8WdlWSFsPs7WLCB6Qg=";
+  };
+
+  vendorHash = "sha256-BqOuZUtyA7a8imzj3Oj1SUZ4k3kNjDYWiPlQRG9I0m8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Terminal-based to-do application built with Bubble Tea";
+    homepage = "https://github.com/handlebargh/yatto";
+    changelog = "https://github.com/handlebargh/yatto/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "yatto";
+  };
+})
