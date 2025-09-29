From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant.custom-components.rako: init at 0.0.6
Date: Mon, 29 Sep 2025 19:41:08 +0000
Message-ID: <447283.patch.5264372851a0@nixpkgs.nixlore.dev>
In-Reply-To: <447283@nixpkgs.nixlore.dev>
References: <447283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447283/commits/5264372851a02f6553243a1e4bd583d5d0efba13
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/rako/package.nix        | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/rako/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/rako/package.nix b/pkgs/servers/home-assistant/custom-components/rako/package.nix
new file mode 100644
index 000000000000..80a7a22424ca
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/rako/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  rakopy,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "princekama";
+  domain = "rako";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "princekama";
+    repo = "home-assistant-rako";
+    rev = "v${version}";
+    hash = "sha256-IwtYigUflnXgISrP/+F75Jy7G2WrgIxoyzqG4zoYP34=";
+  };
+
+  dependencies = [ rakopy ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Home Assistant integration for Rako Controls";
+    changelog = "https://github.com/princekama/home-assistant-rako/releases/tag/v${version}";
+    homepage = "https://github.com/princekama/home-assistant-rako";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
\ No newline at end of file
