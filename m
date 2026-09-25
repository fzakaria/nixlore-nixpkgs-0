From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttt: init at 1.8.0
Date: Fri, 25 Sep 2026 09:44:51 +0000
Message-ID: <566783.patch.d7207e651f33@nixpkgs.nixlore.dev>
In-Reply-To: <566783@nixpkgs.nixlore.dev>
References: <566783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566783/commits/d7207e651f334bcb6d817d4c68b39601467a810e
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttt/package.nix | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttt/package.nix

diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
new file mode 100644
index 000000000000..9de0351243ff
--- /dev/null
+++ b/pkgs/by-name/tt/ttt/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ttt";
+  version = "1.8.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eugenioenko";
+    repo = "ttt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ousuIOWk3TRvPB3cilTXHhhAia0Hn+MUykr7uotA7f8=";
+  };
+
+  vendorHash = "sha256-DUyYhsMzjyhW2vtMRkSUKVBvcgJYZi5iUNVKw48l3+Q=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [ "cmd/ttt" ];
+
+  meta = {
+    description = "IDE that lives in your terminal";
+    homepage = "http://tttedit.dev";
+    downloadPage = "https://github.com/eugenioenko/ttt";
+    changelog = "https://github.com/eugenioenko/ttt/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "ttt";
+  };
+})
