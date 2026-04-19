From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graphify: init
Date: Sun, 19 Apr 2026 14:15:19 +0000
Message-ID: <511402.patch.75cbff956b7f@nixpkgs.nixlore.dev>
In-Reply-To: <511402@nixpkgs.nixlore.dev>
References: <511402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511402/commits/75cbff956b7ffb8acba788bc0925242f0f281a41
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphify/package.nix | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/gr/graphify/package.nix

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
new file mode 100644
index 000000000000..f10fdd43b441
--- /dev/null
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  __structuredAttrs = true;
+  pname = "graphify";
+  version = "0.4.23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "safishamsi";
+    repo = "graphify";
+    tag = "v${version}";
+    hash = "sha256-QEzB1tFBqGhpmI7oudMRC1Ia0CDcm+GYt6AgxMA5zDo=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies =
+    with python3.pkgs;
+    [
+      networkx
+      tree-sitter
+    ]
+    ++ (with python3.pkgs.tree-sitter-grammars; [
+      tree-sitter-c
+      tree-sitter-c-sharp
+      tree-sitter-cpp
+      tree-sitter-elixir
+      tree-sitter-go
+      tree-sitter-java
+      tree-sitter-javascript
+      tree-sitter-julia
+      tree-sitter-kotlin
+      tree-sitter-lua
+      tree-sitter-objc
+      tree-sitter-php
+      tree-sitter-powershell
+      tree-sitter-python
+      tree-sitter-ruby
+      tree-sitter-rust
+      tree-sitter-scala
+      tree-sitter-swift
+      tree-sitter-typescript
+      tree-sitter-verilog
+      tree-sitter-zig
+    ]);
+
+  optional-dependencies = with python3.pkgs; {
+    leiden = [
+      graspologic
+    ];
+    mcp = [
+      mcp
+    ];
+    neo4j = [
+      neo4j
+    ];
+    office = [
+      openpyxl
+      python-docx
+    ];
+    pdf = [
+      html2text
+      pypdf
+    ];
+    svg = [
+      matplotlib
+    ];
+    video = [
+      faster-whisper
+      yt-dlp
+    ];
+    watch = [
+      watchdog
+    ];
+  };
+
+  meta = {
+    description = "AI coding assistant skill. Turn any folder of code, docs, papers, images, or videos into a queryable knowledge graph.";
+    homepage = "https://github.com/safishamsi/graphify";
+    changelog = "https://github.com/safishamsi/graphify/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stunkymonkey ];
+    mainProgram = "graphify";
+  };
+}
