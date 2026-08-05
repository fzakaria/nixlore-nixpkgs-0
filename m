From: "UwU 420" <164377175+uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.opencloud: fix LDAPS and aarch64 WebDriver setup
Date: Wed, 05 Aug 2026 15:45:55 +0000
Message-ID: <549569.patch.e7557380bd8c@nixpkgs.nixlore.dev>
In-Reply-To: <549569@nixpkgs.nixlore.dev>
References: <549569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549569/commits/e7557380bd8c262283e6b4600a7060e9b552f612
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCloud 7.2 switched the IDM default listener from LDAPS on port 9235 to LDAP on port 9236. Enable the LDAPS listener explicitly because the test configures clients to use it.

Pass geckodriver to Selenium explicitly. Selenium Manager does not support aarch64-linux even though geckodriver is already installed by the test.

Assisted-by: OpenAI Codex (GPT-5)
(cherry picked from commit f54c56f1492ebb1d96c695aff61cb66a23c97bd5)
---
 nixos/tests/opencloud.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/opencloud.nix b/nixos/tests/opencloud.nix
index 919ed99f4b5d..25bd5295f68c 100644
--- a/nixos/tests/opencloud.nix
+++ b/nixos/tests/opencloud.nix
@@ -21,12 +21,14 @@ let
         from selenium.webdriver.common.by import By
         from selenium.webdriver import Firefox
         from selenium.webdriver.firefox.options import Options
+        from selenium.webdriver.firefox.service import Service
         from selenium.webdriver.support.ui import WebDriverWait
         from selenium.webdriver.support import expected_conditions as EC
 
         options = Options()
         options.add_argument('--headless')
-        driver = Firefox(options=options)
+        service = Service(executable_path="${lib.getExe pkgs.geckodriver}")
+        driver = Firefox(options=options, service=service)
 
         host = sys.argv[1]
         user = sys.argv[2]
@@ -71,6 +73,7 @@ in
       environment = {
         ADMIN_PASSWORD = adminPassword;
         IDM_CREATE_DEMO_USERS = "true";
+        IDM_LDAPS_ADDR = "127.0.0.1:9235";
         IDM_LDAPS_CERT = "${certs.${domain}.cert}";
         IDM_LDAPS_KEY = "${certs.${domain}.key}";
         OC_INSECURE = "false";
