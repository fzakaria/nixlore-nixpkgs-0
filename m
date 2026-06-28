From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openresty: include nginx-variants test in passthru.tests
Date: Sun, 28 Jun 2026 01:29:55 +0000
Message-ID: <536168.patch.ad3a0656fb8b@nixpkgs.nixlore.dev>
In-Reply-To: <536168@nixpkgs.nixlore.dev>
References: <536168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536168/commits/ad3a0656fb8beae4da9985a2de862f49391f5589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/openresty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 36e3acade7a8..a6dac861edca 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -66,6 +66,7 @@ callPackage ../nginx/generic.nix args rec {
   passthru = {
     tests = {
       inherit (nixosTests) openresty-lua;
+      inherit (nixosTests.nginx-variants) openresty;
     };
     updateScript = lib.getExe (writeShellApplication {
       name = "openresty-update";
