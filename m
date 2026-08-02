From: "Nuno David" <ndavidq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agevault: init at 1.1.2
Date: Sun, 02 Aug 2026 23:17:19 +0000
Message-ID: <548613.patch.24802ae71a11@nixpkgs.nixlore.dev>
In-Reply-To: <548613@nixpkgs.nixlore.dev>
References: <548613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548613/commits/24802ae71a11f843396af4d6d4d4e0ade40b00b2
X-GitHub-Login: ndavd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agevault/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ag/agevault/package.nix

diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
new file mode 100644
index 000000000000..56dd08d45e38
--- /dev/null
+++ b/pkgs/by-name/ag/agevault/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "agevault";
+  version = "1.1.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ndavd";
+    repo = "agevault";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uc4g1dBGIIXciTbZRi7ADfQGiGNe0447kZ+unY1L+w8=";
+  };
+
+  vendorHash = "sha256-yt4K+EcoZMJ36E5qolZdbDoeWp1WhVzppVx6nDrFq2s=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/ndavd/agevault";
+    changelog = "https://github.com/ndavd/agevault/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ ndavd ];
+    mainProgram = "agevault";
+    description = "Directory encryption tool using age file encryption";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+})
