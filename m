From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] vimb: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:07 +0000
Message-ID: <538533.patch.8c024b3d37de@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/8c024b3d37de6296e010ac12148a453173d772fe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimb/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix  | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vi/vimb/package.nix

diff --git a/pkgs/by-name/vi/vimb/package.nix b/pkgs/by-name/vi/vimb/package.nix
new file mode 100644
index 000000000000..f6caf05ee19b
--- /dev/null
+++ b/pkgs/by-name/vi/vimb/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapFirefox,
+  vimb-unwrapped,
+}:
+
+wrapFirefox vimb-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2295cbd90b57..7216d3dc5c0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10898,8 +10898,6 @@ with pkgs;
 
   vimPlugins = recurseIntoAttrs (callPackage ../applications/editors/vim/plugins { });
 
-  vimb = wrapFirefox vimb-unwrapped { };
-
   vivisect =
     with python3Packages;
     toPythonApplication (
