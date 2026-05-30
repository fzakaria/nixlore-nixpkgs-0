From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nginx-config-formatter: add install check
Date: Sat, 30 May 2026 09:24:24 +0000
Message-ID: <525888.patch.07d5fb982050@nixpkgs.nixlore.dev>
In-Reply-To: <525888@nixpkgs.nixlore.dev>
References: <525888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525888/commits/07d5fb982050b69268f6140a3fbdefbd2c93ab97
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If python3 is only in nativeBuildInputs but not buildInputs,
the program builds but doesn't run.

Add this check to keep an eye on that.
---
 pkgs/by-name/ng/nginx-config-formatter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ng/nginx-config-formatter/package.nix b/pkgs/by-name/ng/nginx-config-formatter/package.nix
index c62ea6d1ffec..f1db50e0e47f 100644
--- a/pkgs/by-name/ng/nginx-config-formatter/package.nix
+++ b/pkgs/by-name/ng/nginx-config-formatter/package.nix
@@ -32,6 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
     install -m 0755 $src/nginxfmt.py $out/bin/nginxfmt
   '';
 
+  doInstallCheck = true;
+  # We can't do a version check because there is no version command
+  # but we do want to check that python3 is available
+  installCheckPhase = ''
+    $out/bin/nginxfmt --help
+  '';
+
   meta = {
     description = "Nginx config file formatter";
     maintainers = with lib.maintainers; [ Baughn ];
