From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intensity-normalization: add antspy dependency, move to pkgs/by-name
Date: Tue, 08 Dec 2026 19:08:08 +0000
Message-ID: <599536.patch.d1998e224046@nixpkgs.nixlore.dev>
In-Reply-To: <599536@nixpkgs.nixlore.dev>
References: <599536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599536/commits/d1998e2240461f59fdb4940e30059eda00cf1b3c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intensity-normalization/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix                     | 2 --
 2 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/in/intensity-normalization/package.nix

diff --git a/pkgs/by-name/in/intensity-normalization/package.nix b/pkgs/by-name/in/intensity-normalization/package.nix
new file mode 100644
index 000000000000..723ebdac867c
--- /dev/null
+++ b/pkgs/by-name/in/intensity-normalization/package.nix
@@ -0,0 +1,9 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication (
+  python3Packages.intensity-normalization.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.ants;
+  })
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 148d76ace28f..5500141a37b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1543,8 +1543,6 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
-
   klaus = with python3Packages; toPythonApplication klaus;
 
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
