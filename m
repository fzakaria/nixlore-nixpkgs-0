From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] varnish77: mark as vulnerable to VSV00018
Date: Fri, 20 Mar 2026 11:23:03 +0000
Message-ID: <501597.patch.7dc80f0704d8@nixpkgs.nixlore.dev>
In-Reply-To: <501597@nixpkgs.nixlore.dev>
References: <501597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501597/commits/7dc80f0704d8012fb37a3fed44d61f5f0211c00b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://vinyl-cache.org/security/VSV00018.html
(cherry picked from commit a4b3c2693d7ea501c3bcb36e5a473fb380410a2e)
---
 pkgs/servers/varnish/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 1faf059c808a..7d21f511052e 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -103,6 +103,9 @@ let
         license = lib.licenses.bsd2;
         teams = [ lib.teams.flyingcircus ];
         platforms = lib.platforms.unix;
+        knownVulnerabilities = lib.optionals (lib.versions.major version == "7") [
+          "VSV00018: https://vinyl-cache.org/security/VSV00018.html"
+        ];
       };
     };
 in
