From: "aluoty" <alexanderluo0910@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bhash: init at 1.0.4
Date: Fri, 26 Jun 2026 05:38:41 +0000
Message-ID: <535490.patch.260785329855@nixpkgs.nixlore.dev>
In-Reply-To: <535490@nixpkgs.nixlore.dev>
References: <535490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535490/commits/260785329855e74f1d209f6e4ad416f46e189d9c
X-GitHub-Login: aluoty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/by-name/bh/bhash/package.nix | 35 +++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bh/bhash/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5fa800e210ca..3370cf42eccf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1500,6 +1500,12 @@
     githubId = 169249;
     name = "Alex Brandt";
   };
+  aluoty = {
+    email = "alexanderluo0910@gmail.com";
+    github = "aluoty";
+    githubId = 291213059;
+    name = "Alexander Luo Tingyou";
+  };
   alx = {
     email = "nix@alexgirard.com";
     github = "alx";
diff --git a/pkgs/by-name/bh/bhash/package.nix b/pkgs/by-name/bh/bhash/package.nix
new file mode 100644
index 000000000000..cada913ea145
--- /dev/null
+++ b/pkgs/by-name/bh/bhash/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bhash";
+  version = "1.0.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aluoty";
+    repo = "bhash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ebQGTTAam5tCpo7azvWstblouZS34YcrNvEu3UkYy+k=";
+  };
+
+  nativeBuildInputs = [
+    zig
+  ];
+
+  meta = {
+    description = "Hashing utility built using Zig";
+    homepage = "https://github.com/aluoty/bhash";
+    changelog = "https://github.com/aluoty/bhash/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "bhash";
+    maintainers = with lib.maintainers; [ aluoty ];
+    inherit (zig.meta) platforms;
+  };
+})
