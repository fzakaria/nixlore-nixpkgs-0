From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: init at 1.7.0
Date: Thu, 23 Jul 2026 14:45:14 +0000
Message-ID: <544884.patch.9f23b1006de1@nixpkgs.nixlore.dev>
In-Reply-To: <544884@nixpkgs.nixlore.dev>
References: <544884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544884/commits/9f23b1006de11cdf366537cadfdad6e2c3866512
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/da/datadog-pup/package.nix

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
new file mode 100644
index 000000000000..a6bbe8dc2a36
--- /dev/null
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "datadog-pup";
+  version = "1.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "pup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zXb6SM6ylFVoIg+M7loNvPT45mda1okTSXslfLzOHpQ=";
+  };
+
+  cargoHash = "sha256-b3aDH3UOa7VSiLEGZkr8EIvsZ9WnADnHOL8EOnAKHkM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doCheck = false;
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI for Datadog's observability platform";
+    homepage = "https://github.com/DataDog/pup";
+    changelog = "https://github.com/DataDog/pup/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bobvanderlinden ];
+    mainProgram = "pup";
+    platforms = lib.platforms.linux;
+  };
+})
