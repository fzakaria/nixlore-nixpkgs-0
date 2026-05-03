From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/vaultwarden: fix aarch64-linux compat
Date: Sun, 03 May 2026 23:51:55 +0000
Message-ID: <516278.patch.dc59cda05b92@nixpkgs.nixlore.dev>
In-Reply-To: <516278@nixpkgs.nixlore.dev>
References: <516278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516278/commits/dc59cda05b9206a9d5094d8f4c1998ac6fd5f18e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selenium Manager is just very stupid, so bypass it by looking up
geckodriver ourselves.
---
 nixos/tests/vaultwarden.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index cd799b1b19d4..66432a7e4e8a 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -32,10 +32,11 @@ let
             }
             # python
             ''
-
+              import shutil
               from selenium.webdriver.common.by import By
               from selenium.webdriver import Firefox
               from selenium.webdriver.firefox.options import Options
+              from selenium.webdriver.firefox.service import Service
               from selenium.webdriver.support.ui import WebDriverWait
               from selenium.webdriver.support import expected_conditions as EC
               from selenium.common.exceptions import ElementClickInterceptedException
@@ -50,9 +51,11 @@ let
                           continue
 
 
+              service = Service(shutil.which("geckodriver"))
+
               options = Options()
               options.add_argument('--headless')
-              driver = Firefox(options=options)
+              driver = Firefox(options=options, service=service)
 
               driver.implicitly_wait(20)
               driver.get('https://localhost/#/signup')
