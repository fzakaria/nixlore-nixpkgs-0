From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tock: init at 2.0.4
Date: Mon, 14 Sep 2026 02:44:05 +0000
Message-ID: <563071.patch.7e2eba3d0c44@nixpkgs.nixlore.dev>
In-Reply-To: <563071@nixpkgs.nixlore.dev>
References: <563071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563071/commits/7e2eba3d0c446d419f82f31086bd4a69560b2c03
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tock/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/to/tock/package.nix

diff --git a/pkgs/by-name/to/tock/package.nix b/pkgs/by-name/to/tock/package.nix
new file mode 100644
index 000000000000..21d56c674803
--- /dev/null
+++ b/pkgs/by-name/to/tock/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tock";
+  version = "2.0.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kriuchkov";
+    repo = "tock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8mG25DocVz2cSz2LF2uHPwApCv4KKAYiCm2WGId/zeM=";
+  };
+
+  vendorHash = "sha256-j8npmhZX2hcZYrtDtJWxUXzrBtf5hPOHkInRfuWVb40=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/kriuchkov/tock/internal/app/commands.version=${finalAttrs.version}"
+    "-X=github.com/kriuchkov/tock/internal/app/commands.commit=${finalAttrs.src.rev}"
+    "-X=github.com/kriuchkov/tock/internal/app/commands.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Time tracking tool for the command line";
+    homepage = "https://github.com/kriuchkov/tock";
+    changelog = "https://github.com/kriuchkov/tock/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ricardomaps ];
+    mainProgram = "tock";
+  };
+})
