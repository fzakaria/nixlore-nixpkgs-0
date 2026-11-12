From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/renovate: use structuredAttrs instead of passAsFile
Date: Thu, 12 Nov 2026 11:42:48 +0000
Message-ID: <587151.patch.913248764205@nixpkgs.nixlore.dev>
In-Reply-To: <587151@nixpkgs.nixlore.dev>
References: <587151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587151/commits/913248764205bb9e18416e0c9e0b76b6b6da6d58
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/renovate.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 9df1a4f1e70b..1fa1e3fbab33 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -24,12 +24,13 @@ let
             jq
             cfg.package
           ];
+          strictDeps = true;
           value = builtins.toJSON value;
-          passAsFile = [ "value" ];
           preferLocalBuild = true;
+          __structuredAttrs = true;
         }
         ''
-          jq . "$valuePath"> $out
+          printf "%s" "$value" | jq . > $out
           renovate-config-validator $out
         ''
     ) { };
