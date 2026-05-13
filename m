From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nginx-etag: fix aarch64-linux compat
Date: Wed, 13 May 2026 22:05:49 +0000
Message-ID: <519936.patch.47c5dd575bca@nixpkgs.nixlore.dev>
In-Reply-To: <519936@nixpkgs.nixlore.dev>
References: <519936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519936/commits/47c5dd575bcaad6a2ff1279f61a7b65305ed2945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selenium manager is too dumb to find geckodriver on aarch64-linux by
itself.
---
 nixos/tests/nginx-etag.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nginx-etag.nix b/nixos/tests/nginx-etag.nix
index 88aaefd0e476..a6ced2eba537 100644
--- a/nixos/tests/nginx-etag.nix
+++ b/nixos/tests/nginx-etag.nix
@@ -53,14 +53,18 @@
                 }
                 ''
                   import os
+                  import shutil
                   import time
 
                   from selenium.webdriver import Firefox
                   from selenium.webdriver.firefox.options import Options
+                  from selenium.webdriver.firefox.service import Service
+
+                  service = Service(shutil.which("geckodriver"))
 
                   options = Options()
                   options.add_argument('--headless')
-                  driver = Firefox(options=options)
+                  driver = Firefox(options=options, service=service)
 
                   driver.implicitly_wait(20)
                   driver.get('http://server/')
