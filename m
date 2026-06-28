From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openresty: fix nginx path in resty script
Date: Sun, 28 Jun 2026 01:29:57 +0000
Message-ID: <536168.patch.881a5eba9fa8@nixpkgs.nixlore.dev>
In-Reply-To: <536168@nixpkgs.nixlore.dev>
References: <536168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536168/commits/881a5eba9fa859a99ce3af1885adf492fa7b82db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #383002
---
 pkgs/servers/http/openresty/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 27f0bd52ee89..4910c45a196a 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -67,6 +67,9 @@ callPackage ../nginx/generic.nix args rec {
 
     wrapProgram $out/bin/restydoc \
       --prefix PATH : ${groff}/bin
+
+    substituteInPlace $out/bin/resty \
+      --replace-fail "'bin/nginx'" "'$out/bin/nginx'"
   '';
 
   passthru = {
