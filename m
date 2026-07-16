From: "Raj Nakarja" <raj@siliconwitchery.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] battui: init at 0.3.0
Date: Thu, 16 Jul 2026 13:46:57 +0000
Message-ID: <542584.patch.a928a5416bf8@nixpkgs.nixlore.dev>
In-Reply-To: <542584@nixpkgs.nixlore.dev>
References: <542584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542584/commits/a928a5416bf825ba0cdaaf13b41be5ae74c1b40d
X-GitHub-Login: siliconwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-4-8)
Assisted-by: Claude Code (claude-fable-5)
---
 pkgs/by-name/ba/battui/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ba/battui/package.nix

diff --git a/pkgs/by-name/ba/battui/package.nix b/pkgs/by-name/ba/battui/package.nix
new file mode 100644
index 000000000000..d0a009b8ff73
--- /dev/null
+++ b/pkgs/by-name/ba/battui/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "battui";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "siliconwitch";
+    repo = "battui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4ckx9A8g/chCkFb3TCz8wAkxhnj/aU9DOjZyn8/eg2Q=";
+  };
+
+  vendorHash = "sha256-L/ASdcuE6eeuaKsL9CJioY7UP1F+KxGZ0MU/OzMx+NQ=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    install -Dm644 contrib/systemd/battui-log.service \
+      $out/lib/systemd/user/battui-log.service
+
+    substituteInPlace $out/lib/systemd/user/battui-log.service \
+      --replace-fail /usr/local/bin/battui $out/bin/battui
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tiny battery monitor for the terminal";
+    homepage = "https://github.com/siliconwitch/battui";
+    changelog = "https://github.com/siliconwitch/battui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "battui";
+    maintainers = with lib.maintainers; [ siliconwitch ];
+    platforms = lib.platforms.linux;
+  };
+})
