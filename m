From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxmf: init at 1.0.1
Date: Sun, 14 Jun 2026 17:14:12 +0000
Message-ID: <531723.patch.c9c19e04b9c5@nixpkgs.nixlore.dev>
In-Reply-To: <531723@nixpkgs.nixlore.dev>
References: <531723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531723/commits/c9c19e04b9c5fa8fddc1845fa60b304851b246c9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxmf/package.nix

diff --git a/pkgs/by-name/lx/lxmf/package.nix b/pkgs/by-name/lx/lxmf/package.nix
new file mode 100644
index 000000000000..c3768b15a883
--- /dev/null
+++ b/pkgs/by-name/lx/lxmf/package.nix
@@ -0,0 +1,14 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      lxmf = super.lxmf.override {
+        propagateRns = true;
+      };
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.lxmf
