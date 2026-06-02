From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.goodwe: init at 0.9.9.30
Date: Tue, 02 Jun 2026 04:39:22 +0000
Message-ID: <526973.patch.434dee03acb0@nixpkgs.nixlore.dev>
In-Reply-To: <526973@nixpkgs.nixlore.dev>
References: <526973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526973/commits/434dee03acb041255df772f6b52de6413ccd0deb
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/goodwe/package.nix      | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/goodwe/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/goodwe/package.nix b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
new file mode 100644
index 000000000000..7c969d1423dc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  goodwe,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mletenay";
+  domain = "goodwe";
+  version = "0.9.9.30";
+
+  src = fetchFromGitHub {
+    owner = "mletenay";
+    repo = "home-assistant-goodwe-inverter";
+    tag = "v${version}";
+    hash = "sha256-/R0HBR1369gjjdCInbFzUaBEclw4PJDmgRGHtlUNvCA=";
+  };
+
+  dependencies = [
+    goodwe
+  ];
+
+  ignoreVersionRequirement = [ "goodwe" ];
+
+  meta = {
+    changelog = "https://github.com/mletenay/home-assistant-goodwe-inverter/releases/tag/${src.tag}";
+    description = "Experimental version of Home Assistant integration for Goodwe solar inverters";
+    homepage = "https://github.com/mletenay/home-assistant-goodwe-inverter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ netpleb ];
+  };
+}
