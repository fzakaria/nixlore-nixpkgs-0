From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Wed, 04 Nov 2026 00:10:12 +0000
Message-ID: <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
In-Reply-To: <582910@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910/commits/6ea1193febd1dc21687d7a4056526832c404d51a
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../icloud3/apple-acct-error.patch            | 22 +++++++++++
 .../custom-components/icloud3/package.nix     | 39 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/icloud3/apple-acct-error.patch
 create mode 100644 pkgs/servers/home-assistant/custom-components/icloud3/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/apple-acct-error.patch b/pkgs/servers/home-assistant/custom-components/icloud3/apple-acct-error.patch
new file mode 100644
index 000000000000..8b1b287e2c87
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/icloud3/apple-acct-error.patch
@@ -0,0 +1,22 @@
+The options flow handler never runs `iCloud3_ConfigFlow.__init__`, so
+`self.AppleAcct` only exists once a login has succeeded; the error paths that
+read it raise AttributeError instead of reporting the login failure.
+
+Upstream fixed this in 3.8.0-beta.2 by initialising the attribute in the options
+flow, see
+https://github.com/gcobb321/icloud3/commit/5579a84511bd2420afc495a6ea21a8864eeb1780
+This patch can be dropped once the package ships 3.8.0 or newer.
+
+--- a/custom_components/icloud3/configure/screens/step_apple_acct.py
++++ b/custom_components/icloud3/configure/screens/step_apple_acct.py
+@@ -39,6 +39,10 @@
+ #<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
+ 
+ class OptionsFlow_AppleAccount_Steps:
++    # `iCloud3_OptionsFlowHandler` never runs `iCloud3_ConfigFlow.__init__`, so
++    # `self.AppleAcct` does not exist until a login succeeds and the error paths
++    # that read it raise AttributeError.
++    AppleAcct = None
+ 
+ 
+ #<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
new file mode 100644
index 000000000000..edd7b433b588
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  curl-cffi,
+  fetchFromGitHub,
+  fido2,
+  srp,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "gcobb321";
+  domain = "icloud3";
+  version = "3.7.7";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "icloud3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b2QFG3lz/LsUFMJw3R5D6wPxCoY/ZowctB4IOzarb3c=";
+  };
+
+  dependencies = [
+    curl-cffi
+    fido2
+    srp
+  ];
+
+  # The Apple Account screens read `self.AppleAcct` before a login has assigned
+  # it; see the patch header for the upstream fix.
+  patches = [ ./apple-acct-error.patch ];
+
+  meta = {
+    changelog = "https://github.com/gcobb321/icloud3/releases/tag/${finalAttrs.src.tag}";
+    description = "Device tracker for iCloud devices";
+    homepage = "https://github.com/gcobb321/icloud3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
