From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] gopass: move to by-name
Date: Sun, 14 Dec 2025 02:56:01 +0000
Message-ID: <470593.patch.123beb1ddd55@nixpkgs.nixlore.dev>
In-Reply-To: <470593@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593/commits/123beb1ddd55648ab4c0f7afadc20fed9e065df4
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix     | 107 +++++++++++++++++++++++++
 pkgs/tools/security/gopass/default.nix | 107 -------------------------
 pkgs/top-level/all-packages.nix        |   2 -
 3 files changed, 107 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/go/gopass/package.nix
 delete mode 100644 pkgs/tools/security/gopass/default.nix

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
new file mode 100644
index 000000000000..7f9bbea39498
--- /dev/null
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  makeBinaryWrapper,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  gitMinimal,
+  gnupg,
+  xclip,
+  wl-clipboard,
+  passAlias ? false,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+let
+  wrapperPath = lib.makeBinPath (
+    [
+      gitMinimal
+      gnupg
+      xclip
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wl-clipboard
+    ]
+  );
+in
+buildGoModule (finalAttrs: {
+  pname = "gopass";
+  version = "1.16.1";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  src = fetchFromGitHub {
+    owner = "gopasspw";
+    repo = "gopass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yr66+LUEoONNkSQUQhIWtLvxN0a5YtRVbn/nJRLqn+E=";
+  };
+
+  vendorHash = "sha256-ebnnnAD7SQJrSVOPborHUWd8ThOstIgihEIUjrnCztQ=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+  ];
+
+  postInstall = ''
+    installManPage gopass.1
+    installShellCompletion --cmd gopass \
+      --zsh zsh.completion \
+      --bash bash.completion \
+      --fish fish.completion
+  ''
+  + lib.optionalString passAlias ''
+    ln -s $out/bin/gopass $out/bin/pass
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/gopass \
+      --prefix PATH : "${wrapperPath}" \
+      --set GOPASS_NO_REMINDER true
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    gitMinimal
+  ];
+
+  passthru = {
+    inherit wrapperPath;
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Slightly more awesome Standard Unix Password Manager for Teams. Written in Go";
+    homepage = "https://www.gopass.pw/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rvolosatovs
+      sikmir
+      yzx9
+    ];
+    changelog = "https://github.com/gopasspw/gopass/blob/v${finalAttrs.version}/CHANGELOG.md";
+
+    longDescription = ''
+      gopass is a rewrite of the pass password manager in Go with the aim of
+      making it cross-platform and adding additional features. Our target
+      audience are professional developers and sysadmins (and especially teams
+      of those) who are well versed with a command line interface. One explicit
+      goal for this project is to make it more approachable to non-technical
+      users. We go by the UNIX philosophy and try to do one thing and do it
+      well, providing a stellar user experience and a sane, simple interface.
+    '';
+    mainProgram = "gopass";
+  };
+})
diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
deleted file mode 100644
index 7f9bbea39498..000000000000
--- a/pkgs/tools/security/gopass/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeBinaryWrapper,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  gitMinimal,
-  gnupg,
-  xclip,
-  wl-clipboard,
-  passAlias ? false,
-  nix-update-script,
-  versionCheckHook,
-}:
-
-let
-  wrapperPath = lib.makeBinPath (
-    [
-      gitMinimal
-      gnupg
-      xclip
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      wl-clipboard
-    ]
-  );
-in
-buildGoModule (finalAttrs: {
-  pname = "gopass";
-  version = "1.16.1";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-  ];
-
-  src = fetchFromGitHub {
-    owner = "gopasspw";
-    repo = "gopass";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Yr66+LUEoONNkSQUQhIWtLvxN0a5YtRVbn/nJRLqn+E=";
-  };
-
-  vendorHash = "sha256-ebnnnAD7SQJrSVOPborHUWd8ThOstIgihEIUjrnCztQ=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-    "-X main.commit=${finalAttrs.src.rev}"
-  ];
-
-  postInstall = ''
-    installManPage gopass.1
-    installShellCompletion --cmd gopass \
-      --zsh zsh.completion \
-      --bash bash.completion \
-      --fish fish.completion
-  ''
-  + lib.optionalString passAlias ''
-    ln -s $out/bin/gopass $out/bin/pass
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/gopass \
-      --prefix PATH : "${wrapperPath}" \
-      --set GOPASS_NO_REMINDER true
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    gitMinimal
-  ];
-
-  passthru = {
-    inherit wrapperPath;
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Slightly more awesome Standard Unix Password Manager for Teams. Written in Go";
-    homepage = "https://www.gopass.pw/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      rvolosatovs
-      sikmir
-      yzx9
-    ];
-    changelog = "https://github.com/gopasspw/gopass/blob/v${finalAttrs.version}/CHANGELOG.md";
-
-    longDescription = ''
-      gopass is a rewrite of the pass password manager in Go with the aim of
-      making it cross-platform and adding additional features. Our target
-      audience are professional developers and sysadmins (and especially teams
-      of those) who are well versed with a command line interface. One explicit
-      goal for this project is to make it more approachable to non-technical
-      users. We go by the UNIX philosophy and try to do one thing and do it
-      well, providing a stellar user experience and a sane, simple interface.
-    '';
-    mainProgram = "gopass";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1566cd682797..189ee4b01572 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1645,8 +1645,6 @@ with pkgs;
 
   passExtensions = recurseIntoAttrs pass.extensions;
 
-  gopass = callPackage ../tools/security/gopass { };
-
   gopass-hibp = callPackage ../tools/security/gopass/hibp.nix { };
 
   git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };
