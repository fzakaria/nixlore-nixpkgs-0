From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-env: init at 1.6.0
Date: Sat, 10 Jan 2026 01:40:04 +0000
Message-ID: <478596.patch.79f552632734@nixpkgs.nixlore.dev>
In-Reply-To: <478596@nixpkgs.nixlore.dev>
References: <478596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478596/commits/79f5526327349783bc309338b617d0bd6abec3df
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docker-credential-env/package.nix      | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-credential-env/package.nix

diff --git a/pkgs/by-name/do/docker-credential-env/package.nix b/pkgs/by-name/do/docker-credential-env/package.nix
new file mode 100644
index 000000000000..967af5e43dac
--- /dev/null
+++ b/pkgs/by-name/do/docker-credential-env/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "docker-credential-env";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "isometry";
+    repo = "docker-credential-env";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PnLylYDuDg+FSZ4CUSoQ5gMk4p08FP4OKBxkeIMa+tY=";
+  };
+
+  vendorHash = "sha256-uALgz1TXTIk8UlxTaqYOXvCg9121hMIFfJoYC0jxohk=";
+
+  ldflags =
+    let
+      c = "github.com/docker/docker-credential-helpers/credentials";
+    in
+    [
+      "-s"
+      "-X=${c}.Name=docker-credential-env"
+      "-X=${c}.Package=github.com/isometry/docker-credential-env"
+      "-X=${c}.Version=${finalAttrs.version}"
+      "-X=${c}.Revision=${finalAttrs.src.tag}"
+    ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    changelog = "https://github.com/isometry/docker-credential-env/releases/tag/${finalAttrs.src.tag}";
+    description = "Environment-driven docker credential helper";
+    homepage = "https://github.com/isometry/docker-credential-env";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zowoq ];
+    mainProgram = "docker-credential-env";
+  };
+})
