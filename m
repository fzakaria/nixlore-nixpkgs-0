From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] top-level: identify x86_64-darwin by system
Date: Sun, 19 Jul 2026 00:16:35 +0000
Message-ID: <543362.patch.98a8229d9c44@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/98a8229d9c44b2f7d09def4592252b8bcc3eb8d3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/top-level/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index aa99cf314093..a72d24e6d1b5 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -112,7 +112,10 @@ let
       (throwIfNot (lib.all lib.isFunction crossOverlays) "All crossOverlays passed to nixpkgs must be functions.")
       (
         throwIf (
-          ((localSystem.isDarwin && localSystem.isx86) || (crossSystem.isDarwin && crossSystem.isx86))
+          lib.elem "x86_64-darwin" [
+            localSystem.system
+            crossSystem.system
+          ]
           && config.allowDeprecatedx86_64Darwin != "force"
         ) x86_64DarwinDeprecationMessage
       );
