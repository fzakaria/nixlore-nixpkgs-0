From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inputplumber: remove dbus test service
Date: Tue, 18 Nov 2025 22:16:25 +0000
Message-ID: <463014.patch.26d06389ce51@nixpkgs.nixlore.dev>
In-Reply-To: <463014@nixpkgs.nixlore.dev>
References: <463014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463014/commits/26d06389ce512910a8c4b6a216a53bfd47e74c6d
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inputplumber/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
index 9e9d10f008f4..79ae5e6d91ba 100644
--- a/pkgs/by-name/in/inputplumber/package.nix
+++ b/pkgs/by-name/in/inputplumber/package.nix
@@ -34,6 +34,9 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     cp -r rootfs/usr/* $out/
+
+    # remove testing dbus service
+    rm $out/share/dbus-1/system-services/org.shadowblip.InputPlumber.service
   '';
 
   meta = {
