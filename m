From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devsy: init at 1.16.2
Date: Mon, 06 Jul 2026 23:20:20 +0000
Message-ID: <539095.patch.de4c7343303f@nixpkgs.nixlore.dev>
In-Reply-To: <539095@nixpkgs.nixlore.dev>
References: <539095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095/commits/de4c7343303f82884f67e61dd5d398c2aa46c1de
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/de/devsy/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/de/devsy/package.nix

diff --git a/pkgs/by-name/de/devsy/package.nix b/pkgs/by-name/de/devsy/package.nix
new file mode 100644
index 000000000000..6d7400aa704b
--- /dev/null
+++ b/pkgs/by-name/de/devsy/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "devsy";
+  version = "1.16.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "devsy-org";
+    repo = "devsy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tp79X1TXDaPL2+pAK90WllRWXmHGl5ySzT/X7KSyGGg=";
+  };
+
+  vendorHash = "sha256-3Xw9Uc9zJUqDUf8Xpyh2FHqx2XLGp9edvrvh4VDiATo=";
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 0;
+
+  tags = lib.optionals stdenv.hostPlatform.isLinux [
+    "netgo"
+    "osusergo"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/devsy-org/devsy/pkg/version.version=v${finalAttrs.version}"
+    "-X github.com/devsy-org/devsy/pkg/telemetry/analytics.posthogAPIKey="
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Deploy devcontainers onto cloud providers, Kubernetes, and Docker";
+    homepage = "https://devsy.sh";
+    changelog = "https://github.com/devsy-org/devsy/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ tyceherrman ];
+    mainProgram = "devsy";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
