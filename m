From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] awscli2: fix updateScript version regex
Date: Fri, 30 Oct 2026 19:57:36 +0000
Message-ID: <581111.patch.8af18b13dbde@nixpkgs.nixlore.dev>
In-Reply-To: <581111@nixpkgs.nixlore.dev>
References: <581111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581111/commits/8af18b13dbdedf563ab4414d45088524c2ae6845
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version regex had two capture groups, which nix-update joins, so it
read the tag 2.39.3 as 2.39.3.39.3 and the fetch got a 404.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/aw/awscli2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 64bc0e4ca03e..3cc298efba18 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -189,7 +189,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
       # Excludes 1.x versions from the Github tags list
       extraArgs = [
         "--version-regex"
-        "^(2\\.(.*))"
+        "^(2\\..*)"
       ];
     };
   };
