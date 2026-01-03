From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.myenergi: init at 0.1.14
Date: Sat, 03 Jan 2026 12:36:16 +0000
Message-ID: <476576.patch.dfe30cba8c7e@nixpkgs.nixlore.dev>
In-Reply-To: <476576@nixpkgs.nixlore.dev>
References: <476576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476576/commits/dfe30cba8c7e7c44f4756629c36b14096777a335
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/myenergi/package.nix    | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/myenergi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/myenergi/package.nix b/pkgs/servers/home-assistant/custom-components/myenergi/package.nix
new file mode 100644
index 000000000000..6d97dc5bd7df
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/myenergi/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  lib,
+  black,
+  flake8,
+  myenergi,
+}:
+buildHomeAssistantComponent rec {
+  owner = "CJNE";
+  domain = "myenergi";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "CJNE";
+    repo = "ha-myenergi";
+    tag = version;
+    hash = "sha256-yjgTUA+XZbShGo2+MHmsqnl5XvmA/5YJdU2lLH51k58=";
+  };
+
+  propagatedBuildInputs = [
+    myenergi
+  ];
+
+  meta = {
+    description = "Home Assistant integration for MyEnergi devices";
+    homepage = "https://github.com/CJNE/ha-myenergi/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benediktbroich ];
+  };
+}
