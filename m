From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.nest_protect: 0.4.4 -> 0.5.0
Date: Fri, 30 Oct 2026 20:41:16 +0000
Message-ID: <581129.patch.d4572b6f737c@nixpkgs.nixlore.dev>
In-Reply-To: <581129@nixpkgs.nixlore.dev>
References: <581129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581129/commits/d4572b6f737c1f9ccc820881143c46f930b89b77
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nest_protect/package.nix                  | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
index f5258f819c02..68f9253c3021 100644
--- a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
@@ -2,21 +2,39 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
+  googleapis-common-protos,
+  nix-update-script,
+  protobuf,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytest-timeout,
+  pytestCheckHook,
 }:
 buildHomeAssistantComponent rec {
   owner = "iMicknl";
   domain = "nest_protect";
-  version = "0.4.4";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-nest-protect";
     tag = "v${version}";
-    hash = "sha256-WpQKpYVtmyqLWqhyDsImWvpfWagVWe50zG0RsmeU/8Q=";
+    hash = "sha256-jN2dc4AsRFbnSsbomUtrbLO4WgcTBGxUpuZbaUGmIEA=";
   };
 
-  # AttributeError: 'async_generator' object has no attribute 'data'
-  doCheck = false;
+  dependencies = [
+    googleapis-common-protos
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     changelog = "https://github.com/iMicknl/ha-nest-protect/releases/tag/v${version}";
