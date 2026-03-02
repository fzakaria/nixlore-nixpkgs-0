From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupyter: inherit notebook meta rather than python3 meta
Date: Mon, 02 Mar 2026 22:34:36 +0000
Message-ID: <495995.patch.e99c9fba8b49@nixpkgs.nixlore.dev>
In-Reply-To: <495995@nixpkgs.nixlore.dev>
References: <495995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495995/commits/e99c9fba8b492e24d72930f1adebd265aed65730
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #495922 and brings joy to @mweinelt's notifications
---
 pkgs/applications/editors/jupyter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
index 4e7c915fd920..a11b606907e9 100644
--- a/pkgs/applications/editors/jupyter/default.nix
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -16,7 +16,7 @@ let
       (oldAttrs: {
         inherit (python3.pkgs.notebook) version;
         pname = "jupyter";
-        meta = oldAttrs.meta // {
+        meta = python3.pkgs.notebook.meta // {
           mainProgram = "jupyter";
         };
       });
