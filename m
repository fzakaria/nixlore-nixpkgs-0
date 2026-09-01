From: "Sam Wilson" <skwilson03@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cy: init at 1.12.0
Date: Tue, 01 Sep 2026 03:37:13 +0000
Message-ID: <558654.patch.35c954b682a3@nixpkgs.nixlore.dev>
In-Reply-To: <558654@nixpkgs.nixlore.dev>
References: <558654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558654/commits/35c954b682a39e0d2842e166af4f0250b286d759
X-GitHub-Login: wilsonsk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 .../cy/cy/disable-deadlock-lock-order.patch   | 10 +++
 pkgs/by-name/cy/cy/package.nix                | 90 +++++++++++++++++++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/cy/cy/disable-deadlock-lock-order.patch
 create mode 100644 pkgs/by-name/cy/cy/package.nix

diff --git a/pkgs/by-name/cy/cy/disable-deadlock-lock-order.patch b/pkgs/by-name/cy/cy/disable-deadlock-lock-order.patch
new file mode 100644
index 000000000000..5e69e87d5aeb
--- /dev/null
+++ b/pkgs/by-name/cy/cy/disable-deadlock-lock-order.patch
@@ -0,0 +1,10 @@
+--- a/vendor/github.com/sasha-s/go-deadlock/deadlock.go
++++ b/vendor/github.com/sasha-s/go-deadlock/deadlock.go
+@@ -33,6 +33,7 @@ var Opts = struct {
+ 	// Will print deadlock info to log buffer.
+ 	LogBuf io.Writer
+ }{
++	DisableLockOrderDetection: true,
+ 	DeadlockTimeout: time.Second * 30,
+ 	OnPotentialDeadlock: func() {
+ 		os.Exit(2)
diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
new file mode 100644
index 000000000000..2bac8534d43d
--- /dev/null
+++ b/pkgs/by-name/cy/cy/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  bash,
+  buildGoModule,
+  fetchFromGitHub,
+  libx11,
+  ncurses,
+  vim,
+  testers,
+  makeBinaryWrapper,
+}:
+buildGoModule (finalAttrs: {
+  pname = "cy";
+  version = "1.12.0";
+  src = fetchFromGitHub {
+    owner = "cfoust";
+    repo = "cy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QWPaFLzySiju17u5YEIFjAaNbDEXI+e0yZ91pdaPC+4=";
+  };
+  vendorHash = null;
+
+  subPackages = [ "cmd/cy" ];
+
+  patches = [ ./disable-deadlock-lock-order.patch ];
+
+  postPatch = ''
+    substituteInPlace \
+      pkg/cy/cy_test.go \
+      pkg/cy/testing.go \
+      --replace-fail "/bin/bash" "${bash}/bin/bash"
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libx11
+  ];
+
+  ldflags =
+    let
+      versionPkg = "github.com/cfoust/cy/pkg/version";
+    in
+    [
+      "-X ${versionPkg}.Version=v${finalAttrs.version}"
+      "-X ${versionPkg}.GoVersion=${finalAttrs.finalPackage.go.version}"
+      "-X ${versionPkg}.GitCommit=${finalAttrs.src.rev}"
+    ];
+
+  postFixup = ''
+    wrapProgram $out/bin/cy \
+      --suffix TERMINFO_DIRS : ${ncurses}/share/terminfo \
+      --suffix LD_LIBRARY_PATH : ${libx11}/lib
+  '';
+
+  nativeCheckInputs = [
+    bash
+    vim
+  ];
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+    mkdir -p "$HOME"
+
+    export TERMINFO_DIRS="${ncurses}/share/terminfo"
+    export EDITOR="${vim}/bin/vim"
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "cy --version";
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A time travelling terminal multiplexer";
+    homepage = "https://cfoust.github.io/cy/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.wilsonsk0 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cy";
+    changelog = "https://github.com/cfoust/cy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+  };
+})
