From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ide: add python3 to its environment
Date: Wed, 01 Oct 2025 06:48:07 +0000
Message-ID: <447656.patch.79b721e44ac8@nixpkgs.nixlore.dev>
In-Reply-To: <447656@nixpkgs.nixlore.dev>
References: <447656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447656/commits/79b721e44ac8311f59823d3ab1d202ea28effa3c
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 10ef56583a6d..da527361dd9d 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -24,7 +24,10 @@ appimageTools.wrapType2 {
     substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
   '';
 
-  extraPkgs = pkgs: [ pkgs.libsecret ];
+  extraPkgs = pkgs: [
+    pkgs.libsecret
+    pkgs.python3
+  ];
 
   meta = {
     description = "Open-source electronics prototyping platform";
