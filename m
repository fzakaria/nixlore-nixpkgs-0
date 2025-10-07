From: "n0099" <n@n0099.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add header `Alt-Svc` for http3
Date: Tue, 07 Oct 2025 10:19:19 +0000
Message-ID: <449454.patch.3798ce53c2c8@nixpkgs.nixlore.dev>
In-Reply-To: <449454@nixpkgs.nixlore.dev>
References: <449454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449454/commits/3798ce53c2c8602739f6a533575f734fa03c805e
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://http3-explained.haxx.se/en/h3/h3-altsvc
---
 nixos/modules/services/web-servers/nginx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index a29ad656cad9..02ec59c0e6cc 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -470,6 +470,9 @@ let
           ''}
           ${optionalString (hasSSL && vhost.quic) ''
             http3 ${if vhost.http3 then "on" else "off"};
+            ${optionalString vhost.http3 ''
+              add_header 'Alt-Svc: h3=":$server_port"; ma=86400' always;
+            ''}
             http3_hq ${if vhost.http3_hq then "on" else "off"};
           ''}
           ${optionalString hasSSL ''
