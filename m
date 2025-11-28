From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMix: Default to allowing local networking on darwin
Date: Fri, 28 Nov 2025 18:26:30 +0000
Message-ID: <466015.patch.185c1b5de96c@nixpkgs.nixlore.dev>
In-Reply-To: <466015@nixpkgs.nixlore.dev>
References: <466015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466015/commits/185c1b5de96cc60149a6e89b9ecd50e19a7ae886
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index b8b365cdf01d..d9ff7d120588 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -57,6 +57,8 @@ let
         MIX_DEBUG = if enableDebugInfo then 1 else 0;
         HEX_OFFLINE = 1;
 
+        __darwinAllowLocalNetworking = true;
+
         ERL_COMPILER_OPTIONS =
           let
             options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
