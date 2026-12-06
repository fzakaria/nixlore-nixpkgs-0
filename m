From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-agentic-coder: init at 0.15.0
Date: Sun, 06 Dec 2026 08:48:46 +0000
Message-ID: <598254.patch.8dd5a186197a@nixpkgs.nixlore.dev>
In-Reply-To: <598254@nixpkgs.nixlore.dev>
References: <598254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598254/commits/8dd5a186197a539bc23f9c73337ab5e971760df8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oh/oh-my-agentic-coder/package.nix        | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/oh/oh-my-agentic-coder/package.nix

diff --git a/pkgs/by-name/oh/oh-my-agentic-coder/package.nix b/pkgs/by-name/oh/oh-my-agentic-coder/package.nix
new file mode 100644
index 000000000000..25a1cdb157a4
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-agentic-coder/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  bubblewrap,
+  buildGoModule,
+  kdePackages,
+  makeWrapper,
+  zenity,
+
+  # The sandbox disallows all UDP networking without an option to allow it.
+  # Set this option to true to allow UDP unconditionally.
+  allowUDP ? false,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oh-my-agentic-coder";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "TNG";
+    repo = "oh-my-agentic-coder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hKNvKV4zhcadMW8GWfSJ3kdibtWVydTcNDWQHHncgB0=";
+  };
+
+  vendorHash = "sha256-ZLXFiuYcTI3D2xMlZT3pBWaN9TVWY92aR5MyCIXVHdM=";
+
+  # By default the sandbox allows /bin, /sbin, etc.
+  # For Nix it makes sense to allow reading the store directory.
+  # For NixOS allowing /run/current-system is also useful.
+  postPatch = ''
+    substituteInPlace internal/sandboxprofile/baseline.go \
+      --replace-fail 'Read: []string{' 'Read: []string{ "${builtins.storeDir}", "/run/current-system", '
+  ''
+  + lib.optionalString allowUDP ''
+    substituteInPlace internal/sandboxrun/stage2_linux.go \
+      --replace-fail 'if err := applyDatagramSeccomp(); err != nil {' 'if err := 0; false {';
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # checks require network and at least these binaries:
+  # coreutils curl git jq python3
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/omac \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          bubblewrap
+          kdePackages.kdialog
+          zenity
+        ]
+      }"
+  '';
+
+  meta = {
+    description = "Harness-agnostic coding agent sandbox built on seatbelt/bubblewrap/landlock";
+    homepage = "https://github.com/TNG/oh-my-agentic-coder";
+    changelog = "https://github.com/TNG/oh-my-agentic-coder/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+    mainProgram = "omac";
+  };
+})
