From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.polaris-mqtt: fix filename
Date: Wed, 08 Oct 2025 18:19:08 +0000
Message-ID: <450015.patch.53d1f7335dee@nixpkgs.nixlore.dev>
In-Reply-To: <450015@nixpkgs.nixlore.dev>
References: <450015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450015/commits/53d1f7335deece22cacb8d54ce34f0be27ea83ee
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../polaris-mqtt/default.nix                  | 25 -------------------
 .../polaris-mqtt/package.nix                  | 25 +++++++++++++++++++
 2 files changed, 25 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/polaris-mqtt/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
deleted file mode 100644
index fcac276d5358..000000000000
--- a/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "samoswall";
-  domain = "polaris";
-  version = "1.0.10";
-
-  src = fetchFromGitHub {
-    owner = "samoswall";
-    repo = "polaris-mqtt";
-    tag = "v${version}";
-    hash = "sha256-GxNGZISV/YjMLH2hpoyuyKGvRDiZ3ejI2eJ7o00dqK8=";
-  };
-
-  meta = {
-    description = "Polaris IQ Home devices integration to Home Assistant";
-    homepage = "https://github.com/samoswall/polaris-mqtt";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.k900 ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/polaris-mqtt/package.nix b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/package.nix
new file mode 100644
index 000000000000..fcac276d5358
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "samoswall";
+  domain = "polaris";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "samoswall";
+    repo = "polaris-mqtt";
+    tag = "v${version}";
+    hash = "sha256-GxNGZISV/YjMLH2hpoyuyKGvRDiZ3ejI2eJ7o00dqK8=";
+  };
+
+  meta = {
+    description = "Polaris IQ Home devices integration to Home Assistant";
+    homepage = "https://github.com/samoswall/polaris-mqtt";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.k900 ];
+  };
+}
