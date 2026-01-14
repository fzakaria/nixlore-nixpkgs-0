From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avalonia: remove dependency on Microsoft.WindowsDesktop.App.Ref
Date: Wed, 14 Jan 2026 01:59:40 +0000
Message-ID: <479907.patch.3d154373e5a9@nixpkgs.nixlore.dev>
In-Reply-To: <479907@nixpkgs.nixlore.dev>
References: <479907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479907/commits/3d154373e5a9292f7e914bc3e56a966b3b1fd2fc
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../avalonia/0004-disable-windows-desktop.patch   | 14 ++++++++++++++
 pkgs/by-name/av/avalonia/deps.json                | 15 ---------------
 pkgs/by-name/av/avalonia/package.nix              |  3 +++
 3 files changed, 17 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/av/avalonia/0004-disable-windows-desktop.patch

diff --git a/pkgs/by-name/av/avalonia/0004-disable-windows-desktop.patch b/pkgs/by-name/av/avalonia/0004-disable-windows-desktop.patch
new file mode 100644
index 000000000000..b9ad7048b7cc
--- /dev/null
+++ b/pkgs/by-name/av/avalonia/0004-disable-windows-desktop.patch
@@ -0,0 +1,14 @@
+diff --git a/dirs.proj b/dirs.proj
+index 28a91c8..cd9b8b4 100644
+--- a/dirs.proj
++++ b/dirs.proj
+@@ -22,6 +22,9 @@
+     <ProjectReference Remove="src/Android/**/*.*proj" />
+     <ProjectReference Remove="src/iOS/**/*.*proj" />
+     <ProjectReference Remove="src/Tizen/**/*.*proj" />
++    <ProjectReference Remove="tests/Avalonia.RenderTests.WpfCompare/Avalonia.RenderTests.WpfCompare.csproj" />
++    <ProjectReference Remove="samples/interop/WindowsInteropTest/WindowsInteropTest.csproj" />
++    <ProjectReference Remove="src/Windows/Avalonia.Win32.Interoperability/Avalonia.Win32.Interoperability.csproj" />
+   </ItemGroup>
+ 
+   <ItemGroup Condition="'$(SkipObscurePlatforms)' == 'True'">
diff --git a/pkgs/by-name/av/avalonia/deps.json b/pkgs/by-name/av/avalonia/deps.json
index 9ac49df721a3..5ec6c561ffb2 100644
--- a/pkgs/by-name/av/avalonia/deps.json
+++ b/pkgs/by-name/av/avalonia/deps.json
@@ -875,16 +875,6 @@
     "version": "0.11.4-experimental",
     "hash": "sha256-b3oKUKbr+3Udfl7RWzUY9BR/XWNsN+VmEkBxk6KiFo0="
   },
-  {
-    "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "6.0.36",
-    "hash": "sha256-K8l2UQgrEOJt6w3Q4Jy7dJlXAI1gG6o+2NEBgmG8dG4="
-  },
-  {
-    "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "8.0.22",
-    "hash": "sha256-F8DQPfK1IiD8+H8A85QSBHhzJIo1fmAXwXaSge7EhBE="
-  },
   {
     "pname": "Mono.Cecil",
     "version": "0.11.5",
@@ -3175,11 +3165,6 @@
     "version": "1.4.13",
     "hash": "sha256-pLtx0/2oTKYO1Y1Vg3k/Eli2OWHT5uorGdBp2uXvFfw="
   },
-  {
-    "pname": "Xunit.StaFact",
-    "version": "1.2.46-alpha",
-    "hash": "sha256-GkHy4fEg8nvT2K+N/8KDPpJAtwLgVCLERZa5kO08e2E="
-  },
   {
     "pname": "YamlDotNet",
     "version": "11.2.1",
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 124daceec464..19a69b17e4aa 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -65,6 +65,9 @@ stdenvNoCC.mkDerivation (
         # Microsoft.Common.CurrentVersion.targets(5034,5): error MSB3021: Unable to copy file "[...]/JetBrains.Annotations.dll" to "bin/Debug/JetBrains.Annotations.dll". Access to the path '/build/source/nukebuild/bin/Debug/JetBrains.Annotations.dll' is denied. [/build/source/nukebuild/_build.csproj]
         # This happens because the source packages have symlinks due to linkNuGetPackagesAndSources.
         ./0003-disable-hard-links.patch
+        # Remove dependencies on Microsoft.WindowsDesktop.App.Ref, which sdk
+        # specific and currently not packaged in nixpkgs
+        ./0004-disable-windows-desktop.patch
       ];
 
       # this needs to be match the version being patched above
