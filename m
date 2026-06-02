From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-compontents.mypyllant: disable failing tests
Date: Tue, 02 Jun 2026 13:51:21 +0000
Message-ID: <527144.patch.9deabf686fa9@nixpkgs.nixlore.dev>
In-Reply-To: <527144@nixpkgs.nixlore.dev>
References: <527144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527144/commits/9deabf686fa918f75278a0ba05c3539185959454
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mypyllant/package.nix  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 5a4dd545c493..d2245047d0aa 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -42,6 +42,12 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Re-enable these tests once fixed upstream (see https://github.com/signalkraft/mypyllant-component/pull/448)
+    "test_service_export[test_data6]"
+    "test_service_generate_test_data[test_data6]"
+  ];
+
   meta = {
     description = "Unofficial Home Assistant integration for interacting with myVAILLANT";
     changelog = "https://github.com/signalkraft/mypyllant-component/releases/tag/${src.tag}";
