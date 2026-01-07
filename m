From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/scx: don't escape service args in `SCX_FLAGS`
Date: Wed, 07 Jan 2026 21:57:27 +0000
Message-ID: <477882.patch.6e40b6cadc1f@nixpkgs.nixlore.dev>
In-Reply-To: <477882@nixpkgs.nixlore.dev>
References: <477882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477882/commits/6e40b6cadc1f552c0476b53b541f12c7293c4eb9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, escaping shell args was necessary because they were part of
`ExecStart`, but after switching to environment vars for runtime
overriding, this is no longer necessary and can even cause issues (see
https://github.com/NixOS/nixpkgs/pull/453196#discussion_r2658944826).
---
 nixos/modules/services/scheduling/scx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index 612c4995879a..23c15fd38036 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -109,7 +109,7 @@ in
       };
       environment = {
         SCX_SCHEDULER = cfg.scheduler;
-        SCX_FLAGS = lib.escapeShellArgs cfg.extraArgs;
+        SCX_FLAGS = toString cfg.extraArgs;
       };
 
       wantedBy = [ "multi-user.target" ];
