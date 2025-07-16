From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] useOldCXXAbi: move to by-name
Date: Wed, 16 Jul 2025 20:24:46 +0000
Message-ID: <425903.patch.fab7846989c0@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/fab7846989c02b932f5233c25b5df8b206611065
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/use-old-cxx-abi.sh | 1 -
 pkgs/by-name/us/useOldCXXAbi/hook.sh              | 1 +
 pkgs/by-name/us/useOldCXXAbi/package.nix          | 1 +
 pkgs/top-level/all-packages.nix                   | 4 ----
 4 files changed, 2 insertions(+), 5 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
 create mode 100644 pkgs/by-name/us/useOldCXXAbi/hook.sh
 create mode 100644 pkgs/by-name/us/useOldCXXAbi/package.nix

diff --git a/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh b/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
deleted file mode 100644
index 53335d7a9a7a..000000000000
--- a/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
+++ /dev/null
@@ -1 +0,0 @@
-export NIX_CFLAGS_COMPILE+=" -D_GLIBCXX_USE_CXX11_ABI=0"
diff --git a/pkgs/by-name/us/useOldCXXAbi/hook.sh b/pkgs/by-name/us/useOldCXXAbi/hook.sh
new file mode 100644
index 000000000000..53335d7a9a7a
--- /dev/null
+++ b/pkgs/by-name/us/useOldCXXAbi/hook.sh
@@ -0,0 +1 @@
+export NIX_CFLAGS_COMPILE+=" -D_GLIBCXX_USE_CXX11_ABI=0"
diff --git a/pkgs/by-name/us/useOldCXXAbi/package.nix b/pkgs/by-name/us/useOldCXXAbi/package.nix
new file mode 100644
index 000000000000..ad34022b79c9
--- /dev/null
+++ b/pkgs/by-name/us/useOldCXXAbi/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "use-old-cxx-abi-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa0266eb60bf..26a7667ec52f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -818,10 +818,6 @@ with pkgs;
     name = "separate-debug-info-hook";
   } ../build-support/setup-hooks/separate-debug-info.sh;
 
-  useOldCXXAbi = makeSetupHook {
-    name = "use-old-cxx-abi-hook";
-  } ../build-support/setup-hooks/use-old-cxx-abi.sh;
-
   validatePkgConfig = makeSetupHook {
     name = "validate-pkg-config";
     propagatedBuildInputs = [
