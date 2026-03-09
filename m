From: "IceDBorn" <git.outsider841@simplelogin.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] me3: init at 0.11.0
Date: Mon, 09 Mar 2026 04:07:22 +0000
Message-ID: <498117.patch.067a9fc036e8@nixpkgs.nixlore.dev>
In-Reply-To: <498117@nixpkgs.nixlore.dev>
References: <498117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498117/commits/067a9fc036e8cb97b1d86f5ca7da6c69e367938f
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/me3/package.nix     | 103 ++++++++++++++++++++++++++++
 pkgs/by-name/me/me3/steam-run.patch |  17 +++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/me/me3/package.nix
 create mode 100644 pkgs/by-name/me/me3/steam-run.patch

diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
new file mode 100644
index 000000000000..33a49c668ff4
--- /dev/null
+++ b/pkgs/by-name/me/me3/package.nix
@@ -0,0 +1,103 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  pkgsCross,
+  replaceVars,
+  rustPlatform,
+  steam,
+  symlinkJoin,
+}:
+
+let
+  version = "0.11.0";
+
+  # me3 creates a pipe under /tmp needed by the compat tool subprocess
+  steam-run =
+    (steam.override {
+      privateTmp = false;
+    }).run-free;
+
+  src = fetchFromGitHub {
+    owner = "garyttierney";
+    repo = "me3";
+    tag = "v${version}";
+    sha256 = "sha256-XyeMVPGzNF2syipLz9HPtUg7lhxcEq434FnRH3Ax+HM=";
+  };
+
+  cargoHash = "sha256-T1HeYe9FUC5oy/SDeEd6vV4D9YIGIXMkbzf43gRNyt8=";
+
+  me3-cli = rustPlatform.buildRustPackage (final: {
+    inherit cargoHash version src;
+    pname = "me3-cli";
+
+    # Wrap the compat tool subprocess to support proton's pressure vessel
+    patches = [
+      (replaceVars ./steam-run.patch {
+        steamRun = lib.getExe steam-run;
+      })
+    ];
+
+    cargoBuildFlags = [
+      "--package"
+      "me3-cli"
+    ];
+
+    cargoTestFlags = final.cargoBuildFlags;
+
+    postInstall = ''
+      install -Dm644 distribution/linux/me3-launch.desktop \
+        $out/share/applications/me3-launch.desktop
+      install -Dm644 distribution/linux/me3.xml \
+        $out/share/mime/packages/me3.xml
+      install -Dm644 distribution/assets/me3.png \
+        $out/share/icons/hicolor/128x128/apps/me3.png
+    '';
+  });
+
+  me3-windows = pkgsCross.mingwW64.rustPlatform.buildRustPackage (final: {
+    inherit cargoHash version src;
+    pname = "me3-windows";
+
+    CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS = "-Clink-arg=-lmcfgthread";
+    RUSTC_BOOTSTRAP = 1;
+
+    cargoBuildFlags = [
+      "--package"
+      "me3-launcher"
+      "--package"
+      "me3-mod-host"
+    ];
+
+    cargoTestFlags = final.cargoBuildFlags;
+
+    # Remove useless libme3_mod_host.dll.a
+    postInstall = ''
+      rm -r $out/lib
+    '';
+  });
+in
+symlinkJoin {
+  inherit version;
+  name = "me3";
+
+  paths = [
+    me3-cli
+    me3-windows
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/me3 \
+      --set WINEPATH $out/bin \
+      --add-flags "--windows-binaries-dir $out/bin"
+  '';
+
+  meta = {
+    description = "Framework for modding and instrumenting games.";
+    homepage = "https://github.com/garyttierney/me3";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.icedborn ];
+  };
+}
diff --git a/pkgs/by-name/me/me3/steam-run.patch b/pkgs/by-name/me/me3/steam-run.patch
new file mode 100644
index 000000000000..d9586417afd1
--- /dev/null
+++ b/pkgs/by-name/me/me3/steam-run.patch
@@ -0,0 +1,17 @@
+--- a/crates/cli/src/commands/launch/strategy/compat_tool.rs
++++ b/crates/cli/src/commands/launch/strategy/compat_tool.rs
+@@ -260,10 +260,10 @@
+             tool = parent_tool;
+         }
+ 
+-        let mut command = Command::new(
+-            args.pop_front()
+-                .ok_or_eyre("Compat Tool produced invalid command")?,
+-        );
++        let program = args.pop_front()
++            .ok_or_eyre("Compat Tool produced invalid command")?;
++        let mut command = Command::new("@steamRun@");
++        command.arg(program);
+         command.args(args);
+         command.arg(exe);
+         command.arg("--");
