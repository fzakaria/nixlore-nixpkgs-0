From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] recoll-nox: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:22 +0000
Message-ID: <514031.patch.849b6f85f69a@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/849b6f85f69aa35af7ce35144ed9a291cc6cd159
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recoll-nox/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix        |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/re/recoll-nox/package.nix

diff --git a/pkgs/by-name/re/recoll-nox/package.nix b/pkgs/by-name/re/recoll-nox/package.nix
new file mode 100644
index 000000000000..36fceffab3f1
--- /dev/null
+++ b/pkgs/by-name/re/recoll-nox/package.nix
@@ -0,0 +1,11 @@
+{
+  recoll,
+  ...
+}@args:
+
+recoll.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "recoll" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f7c2cd53dd9..29b1d62def19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3033,8 +3033,6 @@ with pkgs;
     opensslSupport = false;
   };
 
-  recoll-nox = recoll.override { withGui = false; };
-
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
 
   reptor = with python3.pkgs; toPythonApplication reptor;
