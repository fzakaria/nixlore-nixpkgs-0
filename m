From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.rebar3Relx: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:39:28 +0000
Message-ID: <488865.patch.21ea658f976a@nixpkgs.nixlore.dev>
In-Reply-To: <488865@nixpkgs.nixlore.dev>
References: <488865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488865/commits/21ea658f976aeb91f9a115b964b4c99443766b7d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/rebar3-release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 472e64978d52..11d1ebfd3ab4 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -74,7 +74,7 @@ let
 
         inherit src;
 
-        REBAR_IGNORE_DEPS = beamDeps != [ ];
+        env.REBAR_IGNORE_DEPS = beamDeps != [ ];
 
         configurePhase = ''
           runHook preConfigure
