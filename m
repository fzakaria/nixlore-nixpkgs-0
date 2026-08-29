From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] pre-commit: remove obsolete RUSTFLAGS workaround
Date: Sat, 29 Aug 2026 17:01:52 +0000
Message-ID: <557750.patch.e91f7830b86b@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/e91f7830b86b587b6001c648979a4bdbbc86d6af
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 35 +++++++++++---------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index a3437192ed3d..7ccaa0a963fb 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -96,26 +96,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--forked"
   ];
 
-  preCheck =
-    lib.optionalString (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)) ''
-      # Disable outline atomics for rust tests on aarch64-linux.
-      export RUSTFLAGS="-Ctarget-feature=-outline-atomics"
-    ''
-    + ''
-      export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
-             GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
-             VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1
-    ''
-    + lib.optionalString (!i686Linux) ''
-      # Resolve `.NET location: Not found` errors for dotnet tests
-      export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
-    ''
-    + ''
-      git init -b master
-
-      python -m venv --system-site-packages venv
-      source "$PWD/venv/bin/activate"
-    '';
+  preCheck = ''
+    export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
+           GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
+           VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1
+  ''
+  + lib.optionalString (!i686Linux) ''
+    # Resolve `.NET location: Not found` errors for dotnet tests
+    export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
+  ''
+  + ''
+    git init -b master
+
+    python -m venv --system-site-packages venv
+    source "$PWD/venv/bin/activate"
+  '';
 
   postCheck = ''
     deactivate
