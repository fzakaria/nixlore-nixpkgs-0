From: "Bad3r" <25513724+Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undetected-chromedriver: fix homepage metadata
Date: Thu, 29 Jan 2026 08:02:44 +0000
Message-ID: <484989.patch.5bd3ea03f099@nixpkgs.nixlore.dev>
In-Reply-To: <484989@nixpkgs.nixlore.dev>
References: <484989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484989/commits/5bd3ea03f099dd6cca7cb1f5e3946f0d9c0b9c66
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was inheriting chromedriver.meta without overriding homepage,
causing it to point to Google's ChromeDriver documentation instead of the
actual project repository.
---
 pkgs/by-name/un/undetected-chromedriver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/undetected-chromedriver/package.nix b/pkgs/by-name/un/undetected-chromedriver/package.nix
index 6ec572c9ee70..c5cce2c5fb6f 100644
--- a/pkgs/by-name/un/undetected-chromedriver/package.nix
+++ b/pkgs/by-name/un/undetected-chromedriver/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = chromedriver.meta // {
     description = "Custom Selenium ChromeDriver that passes all bot mitigation systems";
+    homepage = "https://github.com/ultrafunkamsterdam/undetected-chromedriver";
     mainProgram = "undetected-chromedriver";
     maintainers = [ ];
   };
