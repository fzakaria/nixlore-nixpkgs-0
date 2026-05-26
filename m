From: "Oskar Manhart" <52569953+oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pelican-wings: init at 1.0.0-rc.1
Date: Tue, 26 May 2026 11:46:24 +0000
Message-ID: <524420.patch.d52af4385dd0@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420/commits/d52af4385dd0ca5fa943df98e7da12003c7ab83b
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: NullCube <nullcub3@gmail.com>
Co-authored-by: Svenum <s.ziegler@holypenguin.net>
Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/pe/pelican-wings/package.nix | 68 +++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelican-wings/package.nix

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
new file mode 100644
index 000000000000..b6ca91c053c1
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  runCommand,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pelican-wings";
+  version = "1.0.0-rc.1";
+
+  src = fetchFromGitHub {
+    owner = "pelican";
+    repo = "wings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TErlxIXSlmxPaEQLLqcHUm+Sum+pjI8hYve0CWpc6hc=";
+  };
+
+  vendorHash = "sha256-2Hs1SfCsf5JYIIRC0VHlfVzRx2e+xrSotqrfbCqMogo=";
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pelican/wings/system.Version=${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "wings version";
+        version = "v${finalAttrs.version}";
+      };
+      help = runCommand "wings-help-test" { } ''
+        ${lib.getExe finalAttrs.finalPackage} --help
+        touch $out
+      '';
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=unstable" ];
+    };
+  };
+
+  meta = {
+    mainProgram = "wings";
+    maintainers = with lib.maintainers; [
+      oskardotglobal
+      Svenum
+      nullcube
+      keenanweaver
+    ];
+    homepage = "https://pelican.dev";
+    changelog = "https://github.com/pelican/wings/releases/tag/v${finalAttrs.version}";
+    description = "Pelican's server control plane";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
