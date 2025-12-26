From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xurlfind3r: init at 1.3.0
Date: Fri, 26 Dec 2025 11:08:55 +0000
Message-ID: <474304.patch.09a4b2dc9eab@nixpkgs.nixlore.dev>
In-Reply-To: <474304@nixpkgs.nixlore.dev>
References: <474304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474304/commits/09a4b2dc9eab5e7436e711d1b43b999117393017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to discover URLs for a given domain

https://github.com/hueristiq/xurlfind3r
---
 pkgs/by-name/xu/xurlfind3r/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/xu/xurlfind3r/package.nix

diff --git a/pkgs/by-name/xu/xurlfind3r/package.nix b/pkgs/by-name/xu/xurlfind3r/package.nix
new file mode 100644
index 000000000000..eb4209a55f72
--- /dev/null
+++ b/pkgs/by-name/xu/xurlfind3r/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "xurlfind3r";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "hueristiq";
+    repo = "xurlfind3r";
+    tag = version;
+    hash = "sha256-Zrjc6/7c8A2Bz4tgia0NGK3H4Bu2eSpHQ6TCQ2zsU3c=";
+  };
+
+  vendorHash = "sha256-4wHSArTutAIGytSWheQF8KgeLymCW3zJVr4GQN7TTXQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool to discover URLs for a given domain";
+    homepage = "https://github.com/hueristiq/xurlfind3r";
+    changelog = "https://github.com/hueristiq/xurlfind3r/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "xurlfind3r";
+  };
+}
