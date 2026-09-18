From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessionprobe: init at 1.0.0
Date: Fri, 18 Sep 2026 19:00:48 +0000
Message-ID: <564689.patch.c99a8c5716c1@nixpkgs.nixlore.dev>
In-Reply-To: <564689@nixpkgs.nixlore.dev>
References: <564689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564689/commits/c99a8c5716c1bbd50e58ef2d242236858d511d5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for evaluating user privileges in web applications

https://github.com/dub-flow/sessionprobe
---
 pkgs/by-name/se/sessionprobe/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/se/sessionprobe/package.nix

diff --git a/pkgs/by-name/se/sessionprobe/package.nix b/pkgs/by-name/se/sessionprobe/package.nix
new file mode 100644
index 000000000000..65ed9c419101
--- /dev/null
+++ b/pkgs/by-name/se/sessionprobe/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sessionprobe";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dub-flow";
+    repo = "sessionprobe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D31H/PnRtYqnBCIQOyuTstETAGNRDL79CCZFFW1D2jM=";
+  };
+
+  vendorHash = "sha256-3aE1uGOxMTbYTHOcgCuTi5JNPBVTgLeI+Gdt8yS50sg=";
+
+  ldflags = [
+    "-s"
+    "-X=main.AppVersion=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Tool for evaluating user privileges in web applications";
+    homepage = "https://github.com/dub-flow/sessionprobe";
+    changelog = "https://github.com/dub-flow/sessionprobe/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sessionprobe";
+  };
+})
