From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimserver: remove vendored AudioScan
Date: Mon, 26 Jan 2026 15:53:56 +0000
Message-ID: <484058.patch.16b8d2716e7a@nixpkgs.nixlore.dev>
In-Reply-To: <484058@nixpkgs.nixlore.dev>
References: <484058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484058/commits/16b8d2716e7a8a7e771dd3e011c78ad84de2da60
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimserver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index 6de031572e4d..6eecc81e51bd 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -99,6 +99,9 @@ perlPackages.buildPerlPackage rec {
     rm -rf CPAN/XML/Parser{,.pm}
     rm -rf CPAN/YAML/XS{,.pm}
 
+    # there's also a copy of AudioScan in lib...
+    rm -rf lib/Audio
+
     ${lib.optionalString (!enableUnfreeFirmware) ''
       # remove unfree firmware
       rm -rf Firmware
