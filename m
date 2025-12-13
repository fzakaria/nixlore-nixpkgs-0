From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chkbit: init at 6.5.0
Date: Sat, 13 Dec 2025 22:45:54 +0000
Message-ID: <470557.patch.eeb676e08056@nixpkgs.nixlore.dev>
In-Reply-To: <470557@nixpkgs.nixlore.dev>
References: <470557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470557/commits/eeb676e0805677bfba1f2b3242035283181e5c64
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chkbit/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ch/chkbit/package.nix

diff --git a/pkgs/by-name/ch/chkbit/package.nix b/pkgs/by-name/ch/chkbit/package.nix
new file mode 100644
index 000000000000..057faa190d33
--- /dev/null
+++ b/pkgs/by-name/ch/chkbit/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "chkbit";
+  version = "6.5.0";
+
+  src = fetchFromGitHub {
+    owner = "laktak";
+    repo = "chkbit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zf5UNpTsdTRym9B2xfuRIBl4Mpv97K+4VVbVPTEWFms=";
+  };
+
+  vendorHash = "sha256-hiXn7LmO4bYti9iufonQSLM1G0BZGB8u0QRqSYBvxNc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.appVersion=${finalAttrs.version}"
+  ];
+
+  # Tests expect binary to be in the source directory
+  preCheck = ''
+    ln -s ../go/bin/chkbit .
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Check your files for data corruption and run quick file deduplication";
+    homepage = "https://github.com/laktak/chkbit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qubitnano ];
+    mainProgram = "chkbit";
+  };
+})
