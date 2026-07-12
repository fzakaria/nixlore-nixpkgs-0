From: "melqtx" <melqtx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tork: init at 0.5.0
Date: Sun, 12 Jul 2026 09:19:08 +0000
Message-ID: <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
In-Reply-To: <540992@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992/commits/b4aa41f868d80514b3ee0063a5861d77a664b102
X-GitHub-Login: melqtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tork/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/to/tork/package.nix

diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
new file mode 100644
index 000000000000..ad4c6af2d9e1
--- /dev/null
+++ b/pkgs/by-name/to/tork/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tork";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "melqtx";
+    repo = "tork";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l8U7h8X9NhMIdnNYXgJIfd/b03GZzbvIGLo0mrcJucU=";
+  };
+
+  vendorHash = "sha256-gQLqY3trLGP/2teQlR+px+/iIKyzEs90pi52ufRXufc=";
+
+  subPackages = [ "cmd/tork" ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    # Tests fail with "mkdir /homeless-shelter: read-only file system" without a writable HOME.
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal torrent search and download client";
+    homepage = "https://github.com/melqtx/tork";
+    changelog = "https://github.com/melqtx/tork/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ melqtx ];
+    mainProgram = "tork";
+    platforms = lib.platforms.unix;
+  };
+})
