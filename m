From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openresty: include nginx-variants test in passthru.tests
Date: Sun, 28 Jun 2026 22:32:31 +0000
Message-ID: <536470.patch.4f30adc91333@nixpkgs.nixlore.dev>
In-Reply-To: <536470@nixpkgs.nixlore.dev>
References: <536470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536470/commits/4f30adc91333afe06750f96764b6bae8008f62d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad3a0656fb8beae4da9985a2de862f49391f5589)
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
