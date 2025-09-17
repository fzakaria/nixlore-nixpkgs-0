From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotip: init at 0.5.0
Date: Wed, 17 Sep 2025 17:54:05 +0000
Message-ID: <443819.patch.d2258b5c66a9@nixpkgs.nixlore.dev>
In-Reply-To: <443819@nixpkgs.nixlore.dev>
References: <443819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443819/commits/d2258b5c66a95c411a6c9dd2c999cc569537eef9
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotip/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/go/gotip/package.nix

diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
new file mode 100644
index 000000000000..d686912c7eab
--- /dev/null
+++ b/pkgs/by-name/go/gotip/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gotip";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "lusingander";
+    repo = "gotip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z5Xk+lTDAvkMOJAR6eIC6rg+CP9wv+CSANdgj+KmPjA=";
+  };
+
+  vendorHash = "sha256-AgyFhoyPyXN5ngTi8iKzbx0wOqlu64gFdrygPOFHZT4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactively pick and run Go tests";
+    homepage = "https://github.com/lusingander/gotip";
+    changelog = "https://github.com/lusingander/gotip/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "gotip";
+  };
+})
