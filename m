From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxHook: prevent sphinxBuilders duplication
Date: Tue, 20 Oct 2026 01:45:23 +0000
Message-ID: <576194.patch.561cf47fc2a3@nixpkgs.nixlore.dev>
In-Reply-To: <576194@nixpkgs.nixlore.dev>
References: <576194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576194/commits/561cf47fc2a3e0bc25666cd65f1236892ade280a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/573479#discussion_r4301285198

Co-authored-by: "Adam C. Stephens" <adam@valkor.net>
---
 pkgs/development/interpreters/python/hooks/sphinx-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index 2d72d3d96caf..37f48f72021b 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -30,6 +30,7 @@ buildSphinxPhase() {
         exit 1
     fi
 
+    __sphinxBuilders=()
     concatTo __sphinxBuilders sphinxBuilders=html
 
     for __builder in "${__sphinxBuilders[@]}"; do
