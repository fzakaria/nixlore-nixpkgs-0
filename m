From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zuse: init at 1.0
Date: Fri, 01 Aug 2025 12:03:02 +0000
Message-ID: <430098.patch.784b2d38e8f4@nixpkgs.nixlore.dev>
In-Reply-To: <430098@nixpkgs.nixlore.dev>
References: <430098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430098/commits/784b2d38e8f42ce4403ebbbb7f0ac2518b95aa9c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuse/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zu/zuse/package.nix

diff --git a/pkgs/by-name/zu/zuse/package.nix b/pkgs/by-name/zu/zuse/package.nix
new file mode 100644
index 000000000000..af031f981148
--- /dev/null
+++ b/pkgs/by-name/zu/zuse/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "zuse";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "babycommando";
+    repo = "zuse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zKAAHvbaR1HnRe6CmAEi/6iAOHCcbGVS1/jSrQwksRk=";
+  };
+
+  vendorHash = "sha256-P7T244d1OpFDqwRu3gdEI1OAqq9EbpL1YO2mlTw0Jew=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IRC client for the terminal made in Go with Bubbletea";
+    homepage = "https://github.com/babycommando/zuse";
+    changelog = "https://github.com/babycommando/zuse/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "zuse";
+  };
+})
