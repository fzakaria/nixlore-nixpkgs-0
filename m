From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/jenkins: Let Jenkins bind to localhost by default
Date: Fri, 21 Aug 2026 23:34:59 +0000
Message-ID: <555238.patch.85658f620bd3@nixpkgs.nixlore.dev>
In-Reply-To: <555238@nixpkgs.nixlore.dev>
References: <555238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555238/commits/85658f620bd36c89a55aba29b864a9b5f68a4888
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In most cases Jenkins likely runs behind a web server like nginx.
Exposing it to other networks without anything in between might be a
security risk. So let it bind to 127.0.0.1 by default.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/continuous-integration/jenkins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 24b357f46976..3e5d1e3e86a3 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -52,7 +52,7 @@ in
       };
 
       listenAddress = lib.mkOption {
-        default = "0.0.0.0";
+        default = "127.0.0.1";
         example = "localhost";
         type = lib.types.str;
         description = ''
