From: "Ben Merritt" <ben@haradion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4v: add Linux desktop entries
Date: Sat, 07 Nov 2026 16:59:50 +0000
Message-ID: <584574.patch.3aae2342edcc@nixpkgs.nixlore.dev>
In-Reply-To: <584574@nixpkgs.nixlore.dev>
References: <584574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584574/commits/3aae2342edccc00eb187bab84645397a868f2958
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4v/linux.nix       |  6 ++++++
 pkgs/by-name/p4/p4v/p4admin.desktop | 13 +++++++++++++
 pkgs/by-name/p4/p4v/p4merge.desktop | 13 +++++++++++++
 pkgs/by-name/p4/p4v/p4v.desktop     | 13 +++++++++++++
 4 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/p4/p4v/p4admin.desktop
 create mode 100644 pkgs/by-name/p4/p4v/p4merge.desktop
 create mode 100644 pkgs/by-name/p4/p4v/p4v.desktop

diff --git a/pkgs/by-name/p4/p4v/linux.nix b/pkgs/by-name/p4/p4v/linux.nix
index 665bf22da20f..2368f8348566 100644
--- a/pkgs/by-name/p4/p4v/linux.nix
+++ b/pkgs/by-name/p4/p4v/linux.nix
@@ -109,6 +109,12 @@ stdenv.mkDerivation {
     for f in p4admin p4merge p4v p4vc; do
       ln -s ${unwrapped}/bin/$f $out/bin
     done
+    mkdir -p $out/share
+    ln -s ${unwrapped}/lib/P4VResources/icons $out/share/icons
+    mkdir -p $out/share/applications
+    substituteAll ${./p4v.desktop} $out/share/applications/p4v.desktop
+    substituteAll ${./p4admin.desktop} $out/share/applications/p4admin.desktop
+    substituteAll ${./p4merge.desktop} $out/share/applications/p4merge.desktop
   '';
   preferLocalBuild = true;
 
diff --git a/pkgs/by-name/p4/p4v/p4admin.desktop b/pkgs/by-name/p4/p4v/p4admin.desktop
new file mode 100644
index 000000000000..a0c24a1bc201
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/p4admin.desktop
@@ -0,0 +1,13 @@
+[Desktop Entry]
+Name=P4Admin
+Version=@version@
+Name[en_GB]=P4Admin
+GenericName=Perforce Administrative Tool
+GenericName[en_GB]=Perforce Administrative Tool
+Comment=Administer Perforce Servers
+Type=Application
+Exec=@out@/bin/p4admin %U
+TryExec=@out@/bin/p4admin
+Icon=@out@/share/icons/p4admin.png
+Terminal=false
+Categories=Development;RevisionControl;Qt;
diff --git a/pkgs/by-name/p4/p4v/p4merge.desktop b/pkgs/by-name/p4/p4v/p4merge.desktop
new file mode 100644
index 000000000000..5dc4051eb6fe
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/p4merge.desktop
@@ -0,0 +1,13 @@
+[Desktop Entry]
+Name=P4Merge
+Version=@version@
+Name[en_GB]=P4Merge
+GenericName=Perforce Merge Tool
+GenericName[en_GB]=Perforce Merge Tool
+Comment=Diff and merge files
+Type=Application
+Exec=@out@/bin/p4merge %U
+TryExec=@out@/bin/p4merge
+Icon=@out@/share/icons/p4merge.png
+Terminal=false
+Categories=Development;RevisionControl;Qt;
diff --git a/pkgs/by-name/p4/p4v/p4v.desktop b/pkgs/by-name/p4/p4v/p4v.desktop
new file mode 100644
index 000000000000..f2a5fd8deab2
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/p4v.desktop
@@ -0,0 +1,13 @@
+[Desktop Entry]
+Name=P4V
+Version=@version@
+Name[en_GB]=P4V
+GenericName=Perforce Visual Client
+GenericName[en_GB]=Perforce Visual Client
+Comment=Interact with Perforce repositories
+Type=Application
+Exec=@out@/bin/p4v %U
+TryExec=@out@/bin/p4v
+Icon=@out@/share/icons/p4v.png
+Terminal=false
+Categories=Development;RevisionControl;Qt;
