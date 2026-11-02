From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ki: fix build with gitpython 3.1.57+
Date: Mon, 02 Nov 2026 21:55:26 +0000
Message-ID: <582429.patch.0ad40ebad94f@nixpkgs.nixlore.dev>
In-Reply-To: <582429@nixpkgs.nixlore.dev>
References: <582429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582429/commits/0ad40ebad94fa4a7870cbf2f40e4d201ad5096dc
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2dc6671b7301ecf0083fb1492dbf9a6b3773db0)
---
 .../ki/ki/fix-gitpython-remote-url-type.patch       | 13 +++++++++++++
 pkgs/by-name/ki/ki/package.nix                      |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch

diff --git a/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch b/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch
new file mode 100644
index 000000000000..94151fc9f0b5
--- /dev/null
+++ b/pkgs/by-name/ki/ki/fix-gitpython-remote-url-type.patch
@@ -0,0 +1,13 @@
+diff --git a/ki/__init__.py b/ki/__init__.py
+index a9e4877..09ea9c1 100644
+--- a/ki/__init__.py
++++ b/ki/__init__.py
+@@ -1460,7 +1460,7 @@ def _pull2(kirepo: KiRepo, col: Collection) -> Collection:
+ 
+     # Create git remote pointing to `remote_repo`, which represents the current
+     # state of the Anki SQLite3 database, and pull it into `lca_repo`.
+-    anki_remote = lca_repo.create_remote(REMOTE_NAME, F.gitd(remote_repo))
++    anki_remote = lca_repo.create_remote(REMOTE_NAME, str(F.gitd(remote_repo)))
+     anki_remote.fetch()
+ 
+     # Handle deleted files, preferring `theirs`.
diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
index 3806ca6a23f3..5905cedee601 100644
--- a/pkgs/by-name/ki/ki/package.nix
+++ b/pkgs/by-name/ki/ki/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication {
     ./fix-beartype-error.patch
     ./replace-deprecated-distutils-with-setuptools.patch
     ./update-to-newer-anki-versions.patch
+    ./fix-gitpython-remote-url-type.patch
   ];
 
   build-system = with python3Packages; [
