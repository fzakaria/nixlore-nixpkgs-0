From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] varnish77: mark as vulnerable to VSV00018
Date: Thu, 19 Mar 2026 16:24:16 +0000
Message-ID: <501351.patch.a4b3c2693d7e@nixpkgs.nixlore.dev>
In-Reply-To: <501351@nixpkgs.nixlore.dev>
References: <501351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501351/commits/a4b3c2693d7ea501c3bcb36e5a473fb380410a2e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://vinyl-cache.org/security/VSV00018.html
---
 pkgs/servers/varnish/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 4d0181c587ba..c60e02ff5963 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -141,6 +141,9 @@ let
           lib.maintainers.osnyx
         ];
         platforms = lib.platforms.unix;
+        knownVulnerabilities = lib.optionals (lib.versions.major version == "7") [
+          "VSV00018: https://vinyl-cache.org/security/VSV00018.html"
+        ];
       };
     };
 in
