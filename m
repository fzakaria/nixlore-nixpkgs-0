From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: fix CS7035 error in azure-activedirectory-identitymodel for .NET 9
Date: Fri, 16 Jan 2026 16:38:57 +0000
Message-ID: <480750.patch.1c62af2604d1@nixpkgs.nixlore.dev>
In-Reply-To: <480750@nixpkgs.nixlore.dev>
References: <480750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480750/commits/1c62af2604d1159be242906e0895c080cc2c1d9d
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...azure-activedirectory-cs7035-warning.patch | 30 +++++++++++++++++++
 pkgs/development/compilers/dotnet/vmr.nix     |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/fix-azure-activedirectory-cs7035-warning.patch

diff --git a/pkgs/development/compilers/dotnet/fix-azure-activedirectory-cs7035-warning.patch b/pkgs/development/compilers/dotnet/fix-azure-activedirectory-cs7035-warning.patch
new file mode 100644
index 000000000000..eae1a69f17e6
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/fix-azure-activedirectory-cs7035-warning.patch
@@ -0,0 +1,30 @@
+diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
+index 0000000..1111111 100644
+--- a/pkgs/development/compilers/dotnet/vmr.nix
++++ b/pkgs/development/compilers/dotnet/vmr.nix
+@@ -184,6 +184,16 @@ stdenv.mkDerivation rec {
+       src/source-build-externals/src/application-insights/.props/_GlobalStaticVersion.props
+   ''
+   + lib.optionalString (lib.versionAtLeast version "9") ''
++    # Fix CS7035 error in azure-activedirectory-identitymodel-extensions-for-dotnet
++    # The version string '8.0.0.70116' doesn't conform to the recommended format
++    mkdir -p src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/src/
++    cat > src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/src/Directory.Build.props << EOF
++<Project>
++  <PropertyGroup>
++    <NoWarn>\$(NoWarn);CS7035</NoWarn>
++  </PropertyGroup>
++</Project>
++EOF
++  ''
++  + ''
+
+     # this fixes compile errors with clang 15 (e.g. darwin)
+     substituteInPlace \
+@@ -397,6 +407,7 @@ stdenv.mkDerivation rec {
+     releaseManifestFile
+   ]
+   ++ lib.optionals (lib.versionAtLeast version "9") [
++    "-p:NoWarn=CS7035"
+     "--source-build"
+   ]
\ No newline at end of file
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index f1c4259bf1c2..5a02af37c1d6 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -138,6 +138,7 @@ stdenv.mkDerivation {
     lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
       ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
       ./vmr-compiler-opt-v9.patch
+      ./fix-azure-activedirectory-cs7035-warning.patch
     ]
     ++ lib.optionals (lib.versionOlder version "9") [
       ./fix-aspnetcore-portable-build.patch
