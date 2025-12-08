From: "David E. C. Kopczynski" <david.kop.dk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ingress: init at 1.2.9
Date: Mon, 08 Dec 2025 12:35:25 +0000
Message-ID: <468963.patch.446fac0159ab@nixpkgs.nixlore.dev>
In-Reply-To: <468963@nixpkgs.nixlore.dev>
References: <468963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468963/commits/446fac0159ab1ff05a2bf2bced0d7d4b4c6ec0b1
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/ingress/package.nix     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ingress/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/ingress/package.nix b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
new file mode 100644
index 000000000000..9c24f074b074
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "lovelylain";
+  domain = "ingress";
+  version = "1.2.9";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "hass_ingress";
+    tag = version;
+    hash = "sha256-jjig0Dl/vdeuN7e25CH5L/Xvc60RM3BiAt3jUw/C9q4=";
+  };
+
+  meta = {
+    changelog = "https://github.com/lovelylain/hass_ingress/releases/tag/${src.tag}";
+    description = "Add additional ingress panels to your Home Assistant frontend";
+    homepage = "https://github.com/lovelylain/hass_ingress";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ David-Kopczynski ];
+  };
+}
