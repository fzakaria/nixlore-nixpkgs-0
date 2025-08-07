From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: add proxyWebsockets as recommended nginx setting
Date: Thu, 07 Aug 2025 23:35:12 +0000
Message-ID: <431884.patch.f49a538a337d@nixpkgs.nixlore.dev>
In-Reply-To: <431884@nixpkgs.nixlore.dev>
References: <431884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431884/commits/f49a538a337d625e0d5a516b05161547d7c6e1b9
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
index de1e256bfef3..60c0e9310acd 100644
--- a/nixos/modules/services/misc/gitlab.md
+++ b/nixos/modules/services/misc/gitlab.md
@@ -21,7 +21,10 @@ frontend proxy:
     virtualHosts."git.example.com" = {
       enableACME = true;
       forceSSL = true;
-      locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
+      locations."/" = {
+        proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
+        proxyWebsockets = true;
+      };
     };
   };
 }
