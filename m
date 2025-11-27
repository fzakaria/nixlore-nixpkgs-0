From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] home-assistant.python.pkgs.pytest-homeassistant-custom-component: skip failing test
Date: Thu, 27 Nov 2025 00:22:12 +0000
Message-ID: <465435.patch.f33a5d1e88de@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/f33a5d1e88de1227d8f26ee448cdaee172c8b670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/pytest-homeassistant-custom-component.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index a08886fa5119..905a92dd469c 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -50,6 +50,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # incompatible with Home Assistant 2025.12.0
+    "test_entry_diagnostics"
+  ];
+
   meta = {
     changelog = "https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/blob/${src.rev}/CHANGELOG.md";
     description = "Package to automatically extract testing plugins from Home Assistant for custom component testing";
