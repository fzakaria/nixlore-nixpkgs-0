From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] nixosTests.bonfire: remove no longer needed workaround
Date: Fri, 07 Aug 2026 02:46:03 +0000
Message-ID: <550073.patch.925a03a4a74a@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/925a03a4a74a5c075be73e60f5a1906cc58fe992
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bonfire/selenium.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/bonfire/selenium.nix b/nixos/tests/bonfire/selenium.nix
index cd60ed04c78f..83fbd0a21b5d 100644
--- a/nixos/tests/bonfire/selenium.nix
+++ b/nixos/tests/bonfire/selenium.nix
@@ -101,11 +101,6 @@ writers.writePython3Bin "selenium-test"
     if not driver.find_element(By.CSS_SELECTOR, 'input#create-user-code-of-conduct-consent').is_selected():
         driver.find_element(By.CSS_SELECTOR, 'input#create-user-code-of-conduct-consent').click()
 
-    # Workaround "Welcome back!" hiding the "Create" button that needs to be click()ed
-    # Documentation: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/#elementclickinterceptedexception
-    welcome = driver.find_element(By.CSS_SELECTOR, 'div[data-id=flash_info]')
-    driver.execute_script("arguments[0].remove();", welcome)
-
     driver.find_element(By.CSS_SELECTOR, 'button[type=submit]').click()
 
     log("Waiting Home page")
