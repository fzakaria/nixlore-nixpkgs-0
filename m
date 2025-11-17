From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.moonraker: fix tests
Date: Mon, 17 Nov 2025 03:02:00 +0000
Message-ID: <462455.patch.b432285eee36@nixpkgs.nixlore.dev>
In-Reply-To: <462455@nixpkgs.nixlore.dev>
References: <462455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462455/commits/b432285eee369eabe703ffeba48a7c1dabd4c070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/moonraker/package.nix    | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index 05cbc40897c3..2cb9f006e74d 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  home-assistant,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-homeassistant-custom-component,
@@ -30,7 +31,8 @@ buildHomeAssistantComponent rec {
     pytest-homeassistant-custom-component
     pytest-cov-stub
     pytestCheckHook
-  ];
+  ]
+  ++ home-assistant.getPackages "camera" home-assistant.python.pkgs;
 
   #skip phases with nothing to do
   dontConfigure = true;
