From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micro: use finalAttrs, drop deprecated options
Date: Sat, 07 Nov 2026 06:27:16 +0000
Message-ID: <584305.patch.3f3fd905853a@nixpkgs.nixlore.dev>
In-Reply-To: <584305@nixpkgs.nixlore.dev>
References: <584305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584305/commits/3f3fd905853a0c8b180aef6cc46229d7263eb623
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 144 +++++++++++++-----------------
 1 file changed, 64 insertions(+), 80 deletions(-)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index 879ad1858170..f4d998eda355 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -4,100 +4,84 @@
   callPackage,
   fetchFromGitHub,
   installShellFiles,
-  stdenv,
   versionCheckHook,
-  # Deprecated options
-  # Remove them as soon as possible
-  withXclip ? null,
-  withWlClipboard ? null,
-  withWlclip ? null,
 }:
 
-let
-  self = buildGoModule {
-    pname = "micro";
-    version = "2.0.15";
+buildGoModule (finalAttrs: {
+  pname = "micro";
+  version = "2.0.15";
 
-    src = fetchFromGitHub {
-      owner = "micro-editor";
-      repo = "micro";
-      rev = "v${self.version}";
-      hash = "sha256-4C6TtMU6PIYX7lO+o4GRVnIsKnYJxjAqPdoOyAwi7Gc=";
-    };
+  src = fetchFromGitHub {
+    owner = "micro-editor";
+    repo = "micro";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4C6TtMU6PIYX7lO+o4GRVnIsKnYJxjAqPdoOyAwi7Gc=";
+  };
 
-    vendorHash = "sha256-bkPd6zB9e4q6N20wbKS8n8zGGITOoScajdPYv7Race0=";
-    proxyVendor = true;
+  vendorHash = "sha256-bkPd6zB9e4q6N20wbKS8n8zGGITOoScajdPYv7Race0=";
+  proxyVendor = true;
 
-    nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles ];
 
-    outputs = [
-      "out"
-      "man"
-    ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
-    subPackages = [ "cmd/micro" ];
+  subPackages = [ "cmd/micro" ];
 
-    ldflags =
-      let
-        t = "github.com/zyedidia/micro/v2/internal";
-        # TODO: switch to this once the source code uses it, passthru.tests.version checks for this
-        # t = "github.com/micro-editor/micro/v2/internal";
-      in
-      [
-        "-s"
-        "-w"
-        "-X ${t}/util.Version=${self.version}"
-        "-X ${t}/util.CommitHash=${self.src.rev}"
-      ];
+  ldflags =
+    let
+      t = "github.com/zyedidia/micro/v2/internal";
+      # TODO: switch to this once the source code uses it, passthru.tests.version checks for this
+      # t = "github.com/micro-editor/micro/v2/internal";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}/util.Version=${finalAttrs.version}"
+      "-X ${t}/util.CommitHash=${finalAttrs.src.rev}"
+    ];
 
-    preBuild = ''
-      GOOS= GOARCH= go generate ./runtime
-    '';
+  preBuild = ''
+    GOOS= GOARCH= go generate ./runtime
+  '';
 
-    postInstall = ''
-      installManPage assets/packaging/micro.1
-      install -Dm444 assets/packaging/micro.desktop $out/share/applications/micro.desktop
-      install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
-    '';
+  postInstall = ''
+    installManPage assets/packaging/micro.1
+    install -Dm444 assets/packaging/micro.desktop $out/share/applications/micro.desktop
+    install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
+  '';
 
-    passthru = {
-      tests = lib.packagesFromDirectoryRecursive {
-        inherit callPackage;
-        directory = ./tests;
-      };
-      wrapper = callPackage ./wrapper.nix { micro = self; };
+  passthru = {
+    tests = lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ./tests;
     };
+    wrapper = callPackage ./wrapper.nix { micro = finalAttrs.finalPackage; };
+  };
 
-    nativeInstallCheckInputs = [ versionCheckHook ];
-    doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-    meta = {
-      homepage = "https://micro-editor.github.io";
-      changelog = "https://github.com/micro-editor/micro/releases/";
-      description = "Modern and intuitive terminal-based text editor";
-      longDescription = ''
-        micro is a terminal-based text editor that aims to be easy to use and
-        intuitive, while also taking advantage of the capabilities of modern
-        terminals.
+  meta = {
+    homepage = "https://micro-editor.github.io";
+    changelog = "https://github.com/micro-editor/micro/releases/";
+    description = "Modern and intuitive terminal-based text editor";
+    longDescription = ''
+      micro is a terminal-based text editor that aims to be easy to use and
+      intuitive, while also taking advantage of the capabilities of modern
+      terminals.
 
-        As its name indicates, micro aims to be somewhat of a successor to the
-        nano editor by being easy to install and use. It strives to be enjoyable
-        as a full-time editor for people who prefer to work in a terminal, or
-        those who regularly edit files over SSH.
-      '';
-      license = lib.licenses.mit;
-      mainProgram = "micro";
-      maintainers = with lib.maintainers; [
-        pbsds
-      ];
-    };
+      As its name indicates, micro aims to be somewhat of a successor to the
+      nano editor by being easy to install and use. It strives to be enjoyable
+      as a full-time editor for people who prefer to work in a terminal, or
+      those who regularly edit files over SSH.
+    '';
+    license = lib.licenses.mit;
+    mainProgram = "micro";
+    maintainers = with lib.maintainers; [
+      pbsds
+    ];
   };
-in
-lib.warnIf (withXclip != null || withWlClipboard != null || withWlclip != null) ''
-  The options `withXclip`, `withWlClipboard`, `withWlclip` were removed. If
-  you are seeking for clipboard support, please consider the following
-  packages:
-  - `micro-with-wl-clipboard`
-  - `micro-with-xclip`
-  - `micro-full`
-'' self
+})
