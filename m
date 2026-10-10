From: "Arne-Zillhardt" <arne-zillhardt@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] markdownfmt: init at 1.1-unstable-2023-10-25
Date: Sat, 10 Oct 2026 16:37:52 +0000
Message-ID: <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
In-Reply-To: <572543@nixpkgs.nixlore.dev>
References: <572543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572543/commits/b19aaad56d7e90cc74d733652e246ef8a3768b16
X-GitHub-Login: Arne-Zillhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/markdownfmt/dependencies.patch | 38 +++++++++++++++++++
 pkgs/by-name/ma/markdownfmt/package.nix       | 38 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ma/markdownfmt/dependencies.patch
 create mode 100644 pkgs/by-name/ma/markdownfmt/package.nix

diff --git a/pkgs/by-name/ma/markdownfmt/dependencies.patch b/pkgs/by-name/ma/markdownfmt/dependencies.patch
new file mode 100644
index 000000000000..b975fa9a123e
--- /dev/null
+++ b/pkgs/by-name/ma/markdownfmt/dependencies.patch
@@ -0,0 +1,38 @@
+diff --git a/go.mod b/go.mod
+index 41afaff..5ecfbd6 100644
+--- a/go.mod
++++ b/go.mod
+@@ -1,3 +1,15 @@
+ module github.com/shurcooL/markdownfmt
+ 
+-require github.com/russross/blackfriday v1.6.0
++go 1.26.7
++
++require (
++	github.com/mattn/go-runewidth v0.0.31
++	github.com/russross/blackfriday v1.6.0
++	github.com/shurcooL/go v0.0.0-20230706063926-5fe729b41b3a
++	golang.org/x/term v0.47.0
++)
++
++require (
++	github.com/clipperhouse/uax29/v2 v2.2.0 // indirect
++	golang.org/x/sys v0.49.0 // indirect
++)
+diff --git a/go.sum b/go.sum
+index 270cecf..0032214 100644
+--- a/go.sum
++++ b/go.sum
+@@ -1,2 +1,12 @@
++github.com/clipperhouse/uax29/v2 v2.2.0 h1:ChwIKnQN3kcZteTXMgb1wztSgaU+ZemkgWdohwgs8tY=
++github.com/clipperhouse/uax29/v2 v2.2.0/go.mod h1:EFJ2TJMRUaplDxHKj1qAEhCtQPW2tJSwu5BF98AuoVM=
++github.com/mattn/go-runewidth v0.0.31 h1:1oCV4ReTlosDBc6rYRw5cL8S/4y8iv5oRl4SJ5IBgwo=
++github.com/mattn/go-runewidth v0.0.31/go.mod h1:3qAiGCV4Koz/yuveO58qUefmUTRm8r0IGEXZ9jeHp/8=
+ github.com/russross/blackfriday v1.6.0 h1:KqfZb0pUVN2lYqZUYRddxF4OR8ZMURnJIG5Y3VRLtww=
+ github.com/russross/blackfriday v1.6.0/go.mod h1:ti0ldHuxg49ri4ksnFxlkCfN+hvslNlmVHqNRXXJNAY=
++github.com/shurcooL/go v0.0.0-20230706063926-5fe729b41b3a h1:ZHfoO7ZJhws9NU1kzZhStUnnVQiPtDe1PzpUnc6HirU=
++github.com/shurcooL/go v0.0.0-20230706063926-5fe729b41b3a/go.mod h1:DNrlr0AR9NsHD/aoc2pPeu4uSBZ/71yCHkR42yrzW3M=
++golang.org/x/sys v0.49.0 h1:XbzkgYJHdqh/8m2Uu0W/dQv8nktxx4BFHp1M0gROTXA=
++golang.org/x/sys v0.49.0/go.mod h1:hNLxWAXmnKAxqDtdwIYC4bM9oQPEecfsnNMuSxOs3og=
++golang.org/x/term v0.47.0 h1:cpyOwQkr2Nzxe2p6KnrTG7Ei2wtzjsuSjhpXXepZ/BM=
++golang.org/x/term v0.47.0/go.mod h1:efAfAuG6RKABvg1ArGebRkvX6LXul14SM67o2e4mUCY=
diff --git a/pkgs/by-name/ma/markdownfmt/package.nix b/pkgs/by-name/ma/markdownfmt/package.nix
new file mode 100644
index 000000000000..5d65ac440d4b
--- /dev/null
+++ b/pkgs/by-name/ma/markdownfmt/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "markdownfmt";
+  version = "1.1-unstable-2023-10-25"; # Last release is from 12 years ago
+
+  src = fetchFromGitHub {
+    owner = "shurcooL";
+    repo = "markdownfmt";
+    rev = "c8f16ef0855c74a8dc9f845f9170b24fb47a15e7";
+    hash = "sha256-bwZKWAyZaGrMQ6bCe77gVszKtATbrKo0/FEvQ7rWz/M=";
+  };
+
+  vendorHash = "sha256-tKguLJIbivPLp7ThA1KYX9LSViNJQkNZ1mzXC6+q+QY=";
+
+  patches = [
+    ./dependencies.patch
+  ];
+
+  ldflags = [
+    "-s"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Markdown formatter. Like gofmt, but for markdown";
+    homepage = "https://github.com/shurcooL/markdownfmt";
+    license = lib.licenses.mit;
+    mainProgram = "markdownfmt";
+    maintainers = with lib.maintainers; [
+      arne-zillhardt
+    ];
+  };
+}
