From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: fix shellcheck issues
Date: Tue, 08 Sep 2026 19:28:27 +0000
Message-ID: <561392.patch.ae98b3f341a7@nixpkgs.nixlore.dev>
In-Reply-To: <561392@nixpkgs.nixlore.dev>
References: <561392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561392/commits/ae98b3f341a74ab75a0ce317ac6b8023a6fb3672
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 547f4e0799e4..3327a5dcf38c 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -353,8 +353,8 @@ in
                 ''
             }
             if [ -n "$undeclared" ]; then
-              echo removing: $undeclared
-              '${ollama}' rm $undeclared
+              echo "removing: $undeclared"
+              echo "$undeclared" | '${xargs}' -r '${ollama}' rm
             fi
           ''}
 
