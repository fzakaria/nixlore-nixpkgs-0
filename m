From: "Ismail Kattakath" <ismail@kattakath.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mermaid-ascii: init at 1.6.1
Date: Sat, 12 Sep 2026 15:51:30 +0000
Message-ID: <562626.patch.fd17eec02a2c@nixpkgs.nixlore.dev>
In-Reply-To: <562626@nixpkgs.nixlore.dev>
References: <562626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562626/commits/fd17eec02a2cb8ccb0c5ddd166e053a3dbf7e6d8
X-GitHub-Login: ismailkattakath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Render Mermaid graphs as ASCII art in the terminal.

https://github.com/AlexanderGrooff/mermaid-ascii
---
 pkgs/by-name/me/mermaid-ascii/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/me/mermaid-ascii/package.nix

diff --git a/pkgs/by-name/me/mermaid-ascii/package.nix b/pkgs/by-name/me/mermaid-ascii/package.nix
new file mode 100644
index 000000000000..fcb4e2f8d84b
--- /dev/null
+++ b/pkgs/by-name/me/mermaid-ascii/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  runCommand,
+  mermaid-ascii,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mermaid-ascii";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "AlexanderGrooff";
+    repo = "mermaid-ascii";
+    tag = finalAttrs.version;
+    hash = "sha256-KYCJIgLwjJR5RM1AdGrV47UhFgpLqwro42E54pzhYWE=";
+  };
+
+  vendorHash = "sha256-S/K6W8KC6YzwZPioucoiwOMd29LPv0J22T3MS0X+W5g=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # The CLI exposes no --version flag, so render a two-node graph instead and
+  # assert both labels and a connecting arrow reach stdout.
+  passthru.tests.render =
+    runCommand "mermaid-ascii-test-render" { nativeBuildInputs = [ mermaid-ascii ]; }
+      ''
+        printf 'graph TD\n  A["alpha"] --> B["beta"]\n' | mermaid-ascii -f - > out.txt
+        grep -q alpha out.txt
+        grep -q beta out.txt
+        grep -q '▼' out.txt
+        touch "$out"
+      '';
+
+  meta = {
+    description = "Render Mermaid graphs as ASCII art in the terminal";
+    longDescription = ''
+      mermaid-ascii reads a Mermaid `graph`/flowchart definition and renders it
+      as ASCII or Unicode box-drawing art, so diagrams can be displayed in a
+      terminal, a plain-text file, or a code comment without an image renderer.
+    '';
+    homepage = "https://github.com/AlexanderGrooff/mermaid-ascii";
+    changelog = "https://github.com/AlexanderGrooff/mermaid-ascii/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "mermaid-ascii";
+    maintainers = with lib.maintainers; [ ismailkattakath ];
+    platforms = lib.platforms.unix;
+  };
+})
