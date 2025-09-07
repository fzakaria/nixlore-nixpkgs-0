From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mitsubishi_wf_rac: init at 2024.12
Date: Sun, 07 Sep 2025 11:38:33 +0000
Message-ID: <440899.patch.33a637d2342b@nixpkgs.nixlore.dev>
In-Reply-To: <440899@nixpkgs.nixlore.dev>
References: <440899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440899/commits/33a637d2342bb06036023fa2f2ff0583c1b8fb65
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mitsubishi_wf_rac/package.nix             | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix b/pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix
new file mode 100644
index 000000000000..cbb06f6f58be
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  aenum,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "jeatheak";
+  domain = "mitsubishi_wf_rac";
+  version = "2024.12";
+
+  src = fetchFromGitHub {
+    owner = "jeatheak";
+    repo = "Mitsubishi-WF-RAC-Integration";
+    rev = version;
+    hash = "sha256-0d3Dvbu0xJJRyHBsxOQMu3q7FaNiNTtVLRxX6AT+zyQ=";
+  };
+
+  dependencies = [ aenum ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Home Assistant custom component for Mitsubishi WF-RAC air conditioning units";
+    homepage = "https://github.com/jeatheak/Mitsubishi-WF-RAC-Integration";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
