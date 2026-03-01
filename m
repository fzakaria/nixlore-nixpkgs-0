From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deadcode: init at 0.42.0
Date: Sun, 01 Mar 2026 11:29:10 +0000
Message-ID: <495493.patch.74e176acc99e@nixpkgs.nixlore.dev>
In-Reply-To: <495493@nixpkgs.nixlore.dev>
References: <495493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495493/commits/74e176acc99ec6eded55e11fd289521b339d11bf
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/de/deadcode/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/de/deadcode/package.nix

diff --git a/pkgs/by-name/de/deadcode/package.nix b/pkgs/by-name/de/deadcode/package.nix
new file mode 100644
index 000000000000..6fb66ffc8d6c
--- /dev/null
+++ b/pkgs/by-name/de/deadcode/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "deadcode";
+  version = "0.42.0";
+
+  src = fetchFromGitHub {
+    owner = "golang";
+    repo = "tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0RiinnIocPaj8Z5jtYGkbFiRf1BXyap4Z8e/sw2FBgg=";
+  };
+
+  vendorHash = "sha256-oYmM+5lNmlP2i78NsG3v4WRhAUbiwS+EFkiicI6MKXA=";
+
+  subPackages = [ "cmd/deadcode" ];
+
+  meta = {
+    description = "Find unreachable functions in Go programs";
+    homepage = "https://pkg.go.dev/golang.org/x/tools/cmd/deadcode";
+    license = lib.licenses.bsd3;
+    mainProgram = "deadcode";
+  };
+})
