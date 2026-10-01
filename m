From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aliyun-cli: 3.4.11 -> 3.5.1
Date: Thu, 01 Oct 2026 07:47:06 +0000
Message-ID: <568922.patch.3b3f866b516e@nixpkgs.nixlore.dev>
In-Reply-To: <568922@nixpkgs.nixlore.dev>
References: <568922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568922/commits/3b3f866b516e2a4786dec60734cef5067e9faabe
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/aliyun/aliyun-cli/releases/tag/v3.5.1

3.5.0 moved the OpenAPI metadata into a new bundledmeta package with two
build modes. The default one reads $ALIYUN_CLI_META_DIR or
./aliyun-openapi-meta at runtime, so a plain build panics in
meta.LoadRepository() on every invocation, --version included. Upstream's
Makefile and release workflow run go generate ./bundledmeta and build
with -tags aliyun_cli_packed_meta, which embeds
bundledmeta/.generated/canonical.pack; do the same here.

preBuild is inherited by the go-modules fetch, which runs before vendor/
exists, so clear it there.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/al/aliyun-cli/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index a655cc7fa0a3..3f72090aef68 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -8,20 +8,32 @@
 
 buildGoModule (finalAttrs: {
   pname = "aliyun-cli";
-  version = "3.4.11";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "aliyun";
     repo = "aliyun-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SMwp0Dei2TCwn7wad8gmdRB81DJIbzB9f4s5Inlej6Y=";
+    hash = "sha256-j7WiJjsQQs2x20jv4Ec3Rbi2fm5+jSi9F7BZACKjUjs=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-smlPjS2kda0ij+3Jch/FKRHm820Zux6vWXooqhm6fCA=";
+  vendorHash = "sha256-DfQQYSTX/aH2z7S/dO7PVCrrU5mjHX/wwtFx83xwLjw=";
 
   subPackages = [ "main" ];
 
+  # Build like upstream's release artifacts: bake the OpenAPI metadata into the binary.
+  tags = [ "aliyun_cli_packed_meta" ];
+
+  # Don't run go generate in the module fetching (preBuild runs before vendor/ exists).
+  overrideModAttrs = _: {
+    preBuild = null;
+  };
+
+  preBuild = ''
+    GOOS= GOARCH= go generate ./bundledmeta
+  '';
+
   ldflags = [
     "-s"
     "-w"
