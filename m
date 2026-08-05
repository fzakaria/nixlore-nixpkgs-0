From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.streamlit-notify: disable failing tests
Date: Wed, 05 Aug 2026 02:38:10 +0000
Message-ID: <549375.patch.e3983c8599ad@nixpkgs.nixlore.dev>
In-Reply-To: <549375@nixpkgs.nixlore.dev>
References: <549375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549375/commits/e3983c8599adc15197632d3a605dfbcf80efa0a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit-notify/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/streamlit-notify/default.nix b/pkgs/development/python-modules/streamlit-notify/default.nix
index 309cf41d09dd..36f2fc4e87d8 100644
--- a/pkgs/development/python-modules/streamlit-notify/default.nix
+++ b/pkgs/development/python-modules/streamlit-notify/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "streamlit_notify" ];
 
+  disabledTests = [
+    # App is not available
+    "TestStreamlitNotifyIntegration"
+  ];
+
   meta = {
     description = "Queues and displays Streamlit Status Elements notifications";
     homepage = "https://github.com/pgarrett-scripps/Streamlit_Notify";
