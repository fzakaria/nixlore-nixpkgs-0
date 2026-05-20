From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] dotnet/wrapper: remove nested list in test inputs
Date: Wed, 20 May 2026 17:48:40 +0000
Message-ID: <522311.patch.94b713302207@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311/commits/94b713302207228970f10a71a01beb66d4581397
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcf72d2db42bb0d9ed1a24bd501e037776bac974)
---
 pkgs/development/compilers/dotnet/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 855928718009..b81cc38e28df 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -115,7 +115,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
               sdk = finalAttrs.finalPackage;
               built = stdenv.mkDerivation {
                 name = "${sdk.name}-test-${name}";
-                buildInputs = [ sdk ] ++ buildInputs ++ lib.optional usePackageSource sdk.packages;
+                buildInputs = [ sdk ] ++ buildInputs ++ lib.optionals usePackageSource sdk.packages;
                 # make sure ICU works in a sandbox
                 propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
                 unpackPhase =
