From: "Aykhan Shahsuvarov" <aykhan.shahs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sarin: init at 1.4.0
Date: Sun, 26 Jul 2026 22:42:08 +0000
Message-ID: <546108.patch.f51828ee9490@nixpkgs.nixlore.dev>
In-Reply-To: <546108@nixpkgs.nixlore.dev>
References: <546108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546108/commits/f51828ee949013ae2db34c10fb0ff046d61cdb84
X-GitHub-Login: aykhans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarin/package.nix | 60 +++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/sa/sarin/package.nix

diff --git a/pkgs/by-name/sa/sarin/package.nix b/pkgs/by-name/sa/sarin/package.nix
new file mode 100644
index 000000000000..fed6fa342bfe
--- /dev/null
+++ b/pkgs/by-name/sa/sarin/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sarin";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "aykhans";
+    repo = "sarin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FOII7kTQW5ywBTQZaAtLVWii6yZPtQceK8tKkhg25Tw=";
+  };
+
+  vendorHash = "sha256-/r2mioVoMbrboumF0sjHhharkGImQAShmiOQtdS5DaE=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "cmd/cli" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=go.aykhans.me/sarin/internal/version.Version=v${finalAttrs.version}"
+  ];
+
+  # GoVersion is read from the build toolchain so it never drifts. The value
+  # contains spaces, so it is single-quoted: `go build` splits -ldflags
+  # shell-style and honours the quotes, keeping it as one -X value.
+  preBuild = ''
+    ldflags+=("-X 'go.aykhans.me/sarin/internal/version.GoVersion=$(go version)'")
+  '';
+
+  # cmd/cli produces a binary named "cli"; rename it to "sarin".
+  postInstall = ''
+    mv $out/bin/cli $out/bin/sarin
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High-performance HTTP load testing tool built with Go and fasthttp";
+    homepage = "https://github.com/aykhans/sarin";
+    changelog = "https://github.com/aykhans/sarin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "sarin";
+    maintainers = with lib.maintainers; [ aykhans ];
+  };
+})
