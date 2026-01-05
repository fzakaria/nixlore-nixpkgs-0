From: "Hugo McNally" <hugo.mcnally@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang-server: init at 0.1.5
Date: Mon, 05 Jan 2026 12:26:06 +0000
Message-ID: <477132.patch.37a3d807660d@nixpkgs.nixlore.dev>
In-Reply-To: <477132@nixpkgs.nixlore.dev>
References: <477132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477132/commits/37a3d807660d546bf4824f322e4629bee84927f9
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 +++
 pkgs/by-name/sl/slang-server/package.nix | 55 ++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/sl/slang-server/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c972ea8a2618..df18235f438d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10796,6 +10796,12 @@
     githubId = 15371828;
     name = "Hugo Lageneste";
   };
+  hugom = {
+    email = "hugo.mcnally@gmail.com";
+    github = "HU90m";
+    githubId = 45573837;
+    name = "Hugo McNally";
+  };
   hugoreeves = {
     email = "hugo@hugoreeves.com";
     github = "HugoReeves";
diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
new file mode 100644
index 000000000000..3b6c77fae683
--- /dev/null
+++ b/pkgs/by-name/sl/slang-server/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  catch2_3,
+  cmake,
+  ninja,
+  fmt_12,
+  mimalloc,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slang-server";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "hudson-trading";
+    repo = "slang-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L/L0jhaqWnwZVt1GWzJYa1/Ztx/c/oPKGw+P8CJQTuI=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace external/slang/external/CMakeLists.txt --replace-fail \
+      'set(mimalloc_min_version "2.2")' \
+      'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    ninja
+  ];
+
+  buildInputs = [
+    boost
+    fmt_12
+    mimalloc
+    catch2_3
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "A SystemVerilog language server based on the Slang library.";
+    homepage = "https://hudson-trading.github.io/slang-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hugom ];
+    mainProgram = "slang-server";
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
