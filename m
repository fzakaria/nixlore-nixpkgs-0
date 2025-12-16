From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: Add NOTE to `securityNonceFile`
Date: Tue, 16 Dec 2025 12:36:50 +0000
Message-ID: <471335.patch.0f9e4925bd30@nixpkgs.nixlore.dev>
In-Reply-To: <471335@nixpkgs.nixlore.dev>
References: <471335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471335/commits/0f9e4925bd30a1a8d99bfeffc42598556fbe3c35
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`JK6^MWnHuS04rgR0Gle*oCb6lEL2S!Nd0i6!aMNC27dxhu&ADq$vlwjNQY9VwNQr` gave

```
nginx: [emerg] unknown "vlwjnqy9vwnqr" variable
nginx: configuration file /etc/nginx/nginx.conf test failed
```

I updated the system at the same time so it took a while to find
the issue.
---
 nixos/modules/services/web-apps/onlyoffice.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 2d0316761ab3..d60c8017afb0 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -34,6 +34,8 @@ in
         This file must be readable both by nginx and by the onlyoffice
         documentserver. Since nginx is added to the onlyoffice group,
         you may want to make the file readable to the onlyoffice group.
+
+        NOTE: The file must be a valid nginx configuration file. The secret must not contain `$` characters, as they will be interpreted as variables by nginx.
       '';
     };
 
