From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] qingjian: init at 0.1.5-unstable-2026-09-29
Date: Wed, 07 Oct 2026 05:45:20 +0000
Message-ID: <571185.patch.cd39ad48a380@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/cd39ad48a380a44b8fc22645fd9873b9e316fc16
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

青简（Qingjian）输入法 Linux 版：本地大模型中文输入法。
聚合包 = 官方 Rust server（qingjian-linux-server）+ 官方 fcitx5 插件
（apps/linux/fcitx5，CMake 构建）+ 官方离线数据包（data-v3：词库 +
hanzhang 整句模型 + assets）。

- 数据包 sha256 与版本来自官方 tools/release/data.lock（data-v3 tag，
  模型并入 qingjian-data.tar.gz，不再单独发布 model.qjm）
- server 的 resource_root() 自动定位 $out/share/qingjian/resources，
  无需环境变量
- 官方 main rev c08ae57cb88b6a4a46f4a5e9c1d6d11c5e69222e
- Cargo.lock 随包提交（cargoLock.lockFile = ./Cargo.lock）：
  eval 阶段不依赖 fetchFromGitHub 产物，规避 CI restrict-eval 限制

已本地验证：nix build 通过（server + 插件 + 数据聚合产物完整）。
---
 maintainers/maintainer-list.nix      | 1 -
 pkgs/by-name/qi/qingjian/package.nix | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c00c4e844e26..12700bc87411 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2201,7 +2201,6 @@
     name = "aos";
   };
   aozora-wings = {
-    email = "105466891+Aozora-Wings@users.noreply.github.com";
     github = "Aozora-Wings";
     githubId = 105466891;
     name = "Aozora Wings";
diff --git a/pkgs/by-name/qi/qingjian/package.nix b/pkgs/by-name/qi/qingjian/package.nix
index 7b7ffcdd702e..45ceac37218f 100644
--- a/pkgs/by-name/qi/qingjian/package.nix
+++ b/pkgs/by-name/qi/qingjian/package.nix
@@ -85,6 +85,8 @@ let
 in
 # 聚合包：server + 插件 + 数据装进同一个 $out
 stdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
   pname = "qingjian";
   version = "0.1.5-unstable-2026-09-29";
 
