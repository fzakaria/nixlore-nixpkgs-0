From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heudiconv: init at python314Packages.heudiconv.version (1.6.0)
Date: Sat, 21 Nov 2026 22:37:43 +0000
Message-ID: <591506.patch.c082ca63c9db@nixpkgs.nixlore.dev>
In-Reply-To: <591506@nixpkgs.nixlore.dev>
References: <591506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591506/commits/c082ca63c9db8cb3eef0593d8820b39bdfb42bd6
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heudiconv/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/he/heudiconv/package.nix

diff --git a/pkgs/by-name/he/heudiconv/package.nix b/pkgs/by-name/he/heudiconv/package.nix
new file mode 100644
index 000000000000..b99c9c2796ed
--- /dev/null
+++ b/pkgs/by-name/he/heudiconv/package.nix
@@ -0,0 +1,10 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.heudiconv.overridePythonAttrs (old: {
+    # for --with-prov option:
+    dependencies = old.dependencies ++ [ python3Packages.rdflib ];
+  })
+)
