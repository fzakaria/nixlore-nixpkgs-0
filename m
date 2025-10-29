From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mongodb: Increase `LimitNOFILE` to upstream recommendation
Date: Wed, 29 Oct 2025 22:02:32 +0000
Message-ID: <456831.patch.4f1ce33804da@nixpkgs.nixlore.dev>
In-Reply-To: <456831@nixpkgs.nixlore.dev>
References: <456831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456831/commits/4f1ce33804daca8436b8a6599496dee8b2648ced
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this in my system journal

```
"msg":"Soft rlimits for open file descriptors too low","attr":{"currentValue":1024,"recommendedMinimum":64000}
```
---
 nixos/modules/services/databases/mongodb.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 1eba6fdc60af..f0dba4828f17 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -151,6 +151,8 @@ in
         Type = "forking";
         TimeoutStartSec = 120; # initial creating of journal can take some time
         PermissionsStartOnly = true;
+        # https://www.mongodb.com/docs/manual/reference/ulimit/#recommended-ulimit-settings
+        LimitNOFILE = lib.mkDefault 64000;
       };
 
       preStart =
