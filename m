From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.scheduler: init at 3.3.8
Date: Thu, 19 Feb 2026 05:15:32 +0000
Message-ID: <491979.patch.9a7e0b7f624c@nixpkgs.nixlore.dev>
In-Reply-To: <491979@nixpkgs.nixlore.dev>
References: <491979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491979/commits/9a7e0b7f624cbd4767fbf921098229dc873989c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/scheduler/package.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/scheduler/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
new file mode 100644
index 000000000000..46241485bd5d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "nielsfaber";
+  domain = "scheduler";
+  version = "3.3.8";
+
+  src = fetchFromGitHub {
+    owner = "nielsfaber";
+    repo = "scheduler-component";
+    tag = "v${version}";
+    hash = "sha256-QN7rkNuj9IBbV2ths7ZdL/EkXFJUpjNbgJNUnAHjLBA=";
+  };
+
+  dontBuild = true;
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Custom component for HA that enables the creation of scheduler entities";
+    homepage = "https://github.com/nielsfaber/scheduler-component";
+    changelog = "https://github.com/nielsfaber/scheduler-component/releases/tag/v${version}";
+    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = licenses.gpl3;
+  };
+}
