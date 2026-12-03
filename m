From: =?utf-8?q?=C3=89douard_Lopez?= <contact@edouard-lopez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishtape: init at version 4.1.1.
Date: Thu, 03 Dec 2026 10:47:30 +0000
Message-ID: <597024.patch.f9c64dfd4e5f@nixpkgs.nixlore.dev>
In-Reply-To: <597024@nixpkgs.nixlore.dev>
References: <597024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597024/commits/f9c64dfd4e5f305801e9595d8c205727bcc72e52
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Compare 4.1.1 to 3.0.1 https://github.com/jorgebucaran/fishtape/compare/3.0.1...4.1.1
* Release notes for 4.0.0
https://github.com/jorgebucaran/fishtape/releases/tag/4.0.0

sha256:
```
❯ nix-hash --flat --base32 --type sha256 ./fishtape-4.1.1.zip
1cf5ahiv5yrwc9zxv3ifqz764b0arndjbzz57zwwr2qrfb9l94dz
```
---
 pkgs/shells/fish/plugins/fishtape_4.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/fishtape_4.nix

diff --git a/pkgs/shells/fish/plugins/fishtape_4.nix b/pkgs/shells/fish/plugins/fishtape_4.nix
new file mode 100644
index 000000000000..0b58a67e2bf9
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fishtape_4.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin (finalAttrs: {
+  pname = "fishtape";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "fishtape";
+    tag = finalAttrs.version;
+    hash = "sha256-1cf5ahiv5yrwc9zxv3ifqz764b0arndjbzz57zwwr2qrfb9l94dz";
+  };
+
+  checkFunctionDirs = [ "./functions" ]; # fishtape is introspective
+  checkPhase = ''
+    fishtape tests/*.fish
+  '';
+
+  meta = {
+    description = "100% pure-Fish test runner";
+    homepage = "https://github.com/jorgebucaran/fishtape";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
