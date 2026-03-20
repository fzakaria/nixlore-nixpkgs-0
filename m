From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drift: init at 0.6.1
Date: Fri, 20 Mar 2026 05:58:56 +0000
Message-ID: <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
In-Reply-To: <501529@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529/commits/19332d1728a88e421a93f5da00fe54135671fe57
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drift/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/dr/drift/package.nix

diff --git a/pkgs/by-name/dr/drift/package.nix b/pkgs/by-name/dr/drift/package.nix
new file mode 100644
index 000000000000..dbfc04027c50
--- /dev/null
+++ b/pkgs/by-name/dr/drift/package.nix
@@ -0,0 +1,53 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "drift";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "phlx0";
+    repo = "drift";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CDQEeP/ZEr4rQcNjMMK692+45E8OCzkDp1JNlJVuokc=";
+  };
+
+  vendorHash = "sha256-FsNa9qp2MnPk1onv/O13mFi+82yP7D4LdILZsNzHs+4=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.tag}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal screensaver that turns idle time into ambient art";
+    longDescription = ''
+      Constellations, rain, particles & braille waves.  Press any key
+      to resume.
+
+      Every OS has a screensaver.  The terminal had nothing — until
+      now.
+    '';
+    homepage = "https://github.com/phlx0/drift";
+    changelog = "https://github.com/phlx0/drift/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mana-byte
+      yiyu
+    ];
+    mainProgram = "drift";
+  };
+})
