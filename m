From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/uwsgi: lib.filter -> lib.elem
Date: Sun, 26 Oct 2025 11:13:22 +0000
Message-ID: <455794.patch.17fd7f8a317b@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/17fd7f8a317bc9c1990fd04b924ebbdc26c4b39e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/uwsgi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index 9708e769e2c0..bbcaaf874948 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -33,7 +33,7 @@ let
           c.plugins or cfg.plugins;
       plugins = unique plugins';
 
-      hasPython3 = filter (n: n == "python3") plugins != [ ];
+      hasPython3 = elem "python3" plugins;
       python = if hasPython3 then cfg.package.python3 else null;
 
       pythonEnv = python.withPackages (c.pythonPackages or (self: [ ]));
