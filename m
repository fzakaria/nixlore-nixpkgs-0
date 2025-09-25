From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] git-recent: move to `pkgs/by-name`
Date: Thu, 25 Sep 2025 19:41:23 +0000
Message-ID: <446131.patch.fa10b447b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <446131@nixpkgs.nixlore.dev>
References: <446131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446131/commits/fa10b447b6a2d6deee5f52387460cb5451ae2ab4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-recent/default.nix | 51 -------------------
 pkgs/by-name/gi/git-recent/package.nix        | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 51 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-recent/default.nix
 create mode 100644 pkgs/by-name/gi/git-recent/package.nix

diff --git a/pkgs/applications/version-management/git-recent/default.nix b/pkgs/applications/version-management/git-recent/default.nix
deleted file mode 100644
index e1c895ce03cb..000000000000
--- a/pkgs/applications/version-management/git-recent/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  gitMinimal,
-  less,
-  util-linuxMinimal,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "git-recent";
-  version = "2.0.4";
-
-  src = fetchFromGitHub {
-    owner = "paulirish";
-    repo = "git-recent";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-b6AWLEXCOza+lIHlvyYs3M6yHGr2StYXzl7OsA9gv/k=";
-  };
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m755 -t $out/bin git-recent
-
-    wrapProgram $out/bin/git-recent \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          gitMinimal
-          less
-          util-linuxMinimal
-        ]
-      }"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/paulirish/git-recent";
-    description = "See your latest local git branches, formatted real fancy";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.jlesquembre ];
-    mainProgram = "git-recent";
-  };
-})
diff --git a/pkgs/by-name/gi/git-recent/package.nix b/pkgs/by-name/gi/git-recent/package.nix
new file mode 100644
index 000000000000..e1c895ce03cb
--- /dev/null
+++ b/pkgs/by-name/gi/git-recent/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  gitMinimal,
+  less,
+  util-linuxMinimal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "git-recent";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "paulirish";
+    repo = "git-recent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b6AWLEXCOza+lIHlvyYs3M6yHGr2StYXzl7OsA9gv/k=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m755 -t $out/bin git-recent
+
+    wrapProgram $out/bin/git-recent \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          gitMinimal
+          less
+          util-linuxMinimal
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/paulirish/git-recent";
+    description = "See your latest local git branches, formatted real fancy";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jlesquembre ];
+    mainProgram = "git-recent";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43851adceefb..43409568f435 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1264,10 +1264,6 @@ with pkgs;
 
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
-  git-recent = callPackage ../applications/version-management/git-recent {
-    util-linux = if stdenv.hostPlatform.isLinux then util-linuxMinimal else util-linux;
-  };
-
   gitRepo = git-repo;
 
   gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
