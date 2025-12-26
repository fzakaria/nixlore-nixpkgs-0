From: "Yaoheng He(Luke)" <62987171+awa2333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rime-flypy: init at 20240827
Date: Fri, 26 Dec 2025 15:08:11 +0000
Message-ID: <474357.patch.fc0cd502a871@nixpkgs.nixlore.dev>
In-Reply-To: <474357@nixpkgs.nixlore.dev>
References: <474357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474357/commits/fc0cd502a87148e126e85c84ad1882d0209aaa7b
X-GitHub-Login: awa2333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-flypy/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-flypy/package.nix

diff --git a/pkgs/by-name/ri/rime-flypy/package.nix b/pkgs/by-name/ri/rime-flypy/package.nix
new file mode 100644
index 000000000000..e645d599949b
--- /dev/null
+++ b/pkgs/by-name/ri/rime-flypy/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  librime,
+  ...
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "rime-flypy";
+  version = "20240827";
+  srcs = [
+    (fetchFromGitHub {
+      owner = "rime";
+      repo = "rime-prelude";
+      name = "prelude";
+      rev = "3c602fdb0dcca7825103e281efc50ef7580f99ec";
+      sha256 = "R9sxeCe1e2A3pn//iGwRr3eTTpgxprjEEjlo15/O19c=";
+    })
+    (fetchFromGitHub {
+      owner = "cubercsl";
+      repo = pname;
+      name = pname;
+      tag = "v${version}";
+      sha256 = "shXcDjAaClemaOsE9ajZBedUzYKLw+ZATDTuyAu+zUc=";
+    })
+  ];
+  sourceRoot = ".";
+  preBuild = ''
+    mv prelude/* ${pname}
+    cd ${pname}
+  '';
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+  nativeBuildInputs = [
+    librime
+  ];
+  meta = {
+    description = "flypy schema for rime";
+    longDesrciption = "小鹤音形 rime 挂接文件";
+    homepage = "https://flypy.cc";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ yaoheng ];
+    license = lib.licenses.unfree;
+  };
+}
