From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tick: init at 0.1.1
Date: Mon, 06 Apr 2026 03:30:24 +0000
Message-ID: <507161.patch.8e081c3268ff@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/8e081c3268ff891f09e4ec5e376ed697719b8d6e
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal dashboard showing nightly host upgrade quota to hit a deadline.

https://github.com/zachthieme/tick
---
 pkgs/by-name/ti/tick/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ti/tick/package.nix

diff --git a/pkgs/by-name/ti/tick/package.nix b/pkgs/by-name/ti/tick/package.nix
new file mode 100644
index 000000000000..d553bbc529b5
--- /dev/null
+++ b/pkgs/by-name/ti/tick/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tick";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "zachthieme";
+    repo = "tick";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dnAsyGjVcLjmSe0Go1mJWhzuSpMnq8tUYmfXiOdRVOQ=";
+  };
+
+  vendorHash = "sha256-3AGoHAxfwXaano2hYf0wa/VoYQmjZuRnpCr6QXTILMc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Terminal dashboard showing nightly host upgrade quota to hit a deadline";
+    homepage = "https://github.com/zachthieme/tick";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "tick";
+  };
+})
