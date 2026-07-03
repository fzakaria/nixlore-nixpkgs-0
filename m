From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast: init at 0-unstable-2026-07-01
Date: Fri, 03 Jul 2026 04:36:18 +0000
Message-ID: <538022.patch.a10b5b504a89@nixpkgs.nixlore.dev>
In-Reply-To: <538022@nixpkgs.nixlore.dev>
References: <538022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538022/commits/a10b5b504a89db18e7d0606d052aef5994d90368
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fa/fast/package.nix

diff --git a/pkgs/by-name/fa/fast/package.nix b/pkgs/by-name/fa/fast/package.nix
new file mode 100644
index 000000000000..ed7bfbb7357d
--- /dev/null
+++ b/pkgs/by-name/fa/fast/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "fast";
+  version = "0-unstable-2026-07-01";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "maaslalani";
+    repo = "fast";
+    rev = "26d8fc9c189ba748c68f8930af11dee5c2467f7e";
+    hash = "sha256-YeDx082+ySqzamo9UutFTXXkrb37nmqt3ZUNzUHShf4=";
+  };
+
+  vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
+
+  meta = {
+    homepage = "https://github.com/maaslalani/fast";
+    description = "Internet speed test in your terminal";
+    license = lib.licenses.mit;
+    mainProgram = "fast";
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.unix;
+  };
+}
