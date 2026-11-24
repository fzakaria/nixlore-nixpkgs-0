From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datalad: migrate wrapper to by-name
Date: Tue, 24 Nov 2026 00:49:11 +0000
Message-ID: <592364.patch.7a407b1d8fb1@nixpkgs.nixlore.dev>
In-Reply-To: <592364@nixpkgs.nixlore.dev>
References: <592364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592364/commits/7a407b1d8fb1d4a786d5f54411f47d0dffed932d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datalad/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/da/datalad/package.nix

diff --git a/pkgs/by-name/da/datalad/package.nix b/pkgs/by-name/da/datalad/package.nix
new file mode 100644
index 000000000000..e129ee2f3933
--- /dev/null
+++ b/pkgs/by-name/da/datalad/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.datalad
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99696acf2d8d..29dffbd7d09f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1040,8 +1040,6 @@ with pkgs;
 
   bump2version = with python3Packages; toPythonApplication bump2version;
 
-  datalad = with python3Packages; toPythonApplication datalad;
-
   datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
