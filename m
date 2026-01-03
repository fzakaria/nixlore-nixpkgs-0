From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.valetudo: init at 2025.12.0
Date: Sat, 03 Jan 2026 14:29:00 +0000
Message-ID: <476609.patch.3de3afea772e@nixpkgs.nixlore.dev>
In-Reply-To: <476609@nixpkgs.nixlore.dev>
References: <476609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476609/commits/3de3afea772e151db8fdc761aea0103ce1737cf4
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/valetudo/package.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/valetudo/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/valetudo/package.nix b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
new file mode 100644
index 000000000000..ec7076d543d4
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
@@ -0,0 +1,23 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+}:
+buildHomeAssistantComponent rec {
+  owner = "Hypfer";
+  domain = "valetudo";
+  version = "2025.12.0";
+
+  src = fetchFromGitHub {
+    owner = "Hypfer";
+    repo = "hass-valetudo";
+    tag = "${version}";
+    hash = "sha256-dHrN9Bbmm3J47MRmwExZH6Mi4RvRBZdQ4R1xeCewcSc=";
+  };
+  meta = {
+    description = "Valetudo for Home Assistant";
+    homepage = "https://github.com/Hypfer/hass-valetudo";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benediktbroich ];
+  };
+}
