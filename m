From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] home-assistant-custom-components.polaris-mqtt: init at 1.0.10
Date: Tue, 07 Oct 2025 17:44:20 +0000
Message-ID: <449581.patch.d1c015f8e2c3@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/d1c015f8e2c3372983a4184c4a9abf178053864e
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../polaris-mqtt/default.nix                  | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
new file mode 100644
index 000000000000..fcac276d5358
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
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
