From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] chatgpt: select the Nix CLI output for updater fixtures
Date: Mon, 12 Oct 2026 23:45:32 +0000
Message-ID: <573416.patch.5dc23b44a95f@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416/commits/5dc23b44a95f5e610f8d6b59ba23a50d8b6ef8b1
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/test-update.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/test-update.nix b/pkgs/by-name/ch/chatgpt/test-update.nix
index c1a36bff86f1..f2de7a07cd99 100644
--- a/pkgs/by-name/ch/chatgpt/test-update.nix
+++ b/pkgs/by-name/ch/chatgpt/test-update.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   runCommand,
   python3,
   bash,
@@ -23,7 +24,7 @@ runCommand "chatgpt-updater-test"
       gawk
       jq
       libxml2
-      nix
+      (lib.getBin nix)
     ];
   }
   ''
