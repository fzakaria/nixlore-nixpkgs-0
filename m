From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wen: init at 1.10.0
Date: Mon, 06 Apr 2026 03:30:26 +0000
Message-ID: <507161.patch.cf8ea5ea78d4@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/cf8ea5ea78d4bed1327c9326bef20a3f4bfc0bd9
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Natural language date parser and interactive terminal calendar.

https://github.com/zachthieme/wen
---
 pkgs/by-name/we/wen/package.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/we/wen/package.nix

diff --git a/pkgs/by-name/we/wen/package.nix b/pkgs/by-name/we/wen/package.nix
new file mode 100644
index 000000000000..c2f04ba925c3
--- /dev/null
+++ b/pkgs/by-name/we/wen/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "wen";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "zachthieme";
+    repo = "wen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cue+Tw5/yGID41lnyY6yFh3f3W/fjfEUltMVo7hEKjE=";
+  };
+
+  vendorHash = "sha256-PI8k21Wiy2XgecmdZVUIzEF/l4FzfTtvuJIHqoeVufU=";
+
+  subPackages = [ "cmd/wen" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Natural language date parser and interactive terminal calendar";
+    homepage = "https://github.com/zachthieme/wen";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "wen";
+  };
+})
