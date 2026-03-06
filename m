From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-tui: init at 0.7.1
Date: Fri, 06 Mar 2026 17:24:39 +0000
Message-ID: <497278.patch.4dcbbb357630@nixpkgs.nixlore.dev>
In-Reply-To: <497278@nixpkgs.nixlore.dev>
References: <497278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497278/commits/4dcbbb3576302ecccd06c1cbdd5c0e7d97fa9346
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-tui/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ot/otel-tui/package.nix

diff --git a/pkgs/by-name/ot/otel-tui/package.nix b/pkgs/by-name/ot/otel-tui/package.nix
new file mode 100644
index 000000000000..a33b813dfd54
--- /dev/null
+++ b/pkgs/by-name/ot/otel-tui/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "otel-tui";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "ymtdzzz";
+    repo = "otel-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+OvbBmFGyS5tpFtgn1DDxWp+LD5BAl9ojSIDGokfcRk=";
+  };
+
+  vendorHash = "sha256-2cH4DYogEfVywynfpZk6XfaiZaNyzbsDiwGSwolREPQ=";
+
+  env.GOWORK = "off";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [ "." ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal OpenTelemetry viewer inspired by otel-desktop-viewer";
+    homepage = "https://github.com/ymtdzzz/otel-tui";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "otel-tui";
+  };
+})
