From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildLayeredImage: fix configureFlags syntax in nixosTests
Date: Sat, 16 May 2026 14:04:37 +0000
Message-ID: <520933.patch.cc6290d072ab@nixpkgs.nixlore.dev>
In-Reply-To: <520933@nixpkgs.nixlore.dev>
References: <520933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520933/commits/cc6290d072ab5bda904f8af8ff2e1bb9ff8a50d8
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The string added to `configureFlags` for building `hello`
for nixosTests example
«layered image with files owned by a user other than root»
had a leading space, leading to error

	configure flags: --disable-dependency-tracking --prefix=/nix/store/kwdkh22lfr3irggg076jpydbk1556iax-hello-2.12.3 \ --program-prefix=layeredImageWithFakeRootCommands-
	configure: error: invalid variable name: ' --program-prefix'

when running `./configure` for that custom `hello`, making
`nixosTests.allDrivers.docker-tools` fail.
---
 pkgs/build-support/docker/examples.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 074e37b61d8c..a37cdd004c04 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -704,7 +704,7 @@ rec {
           finalAttrs: prevAttrs: {
             # A unique `hello` to make sure that it isn't included via another mechanism by accident.
             configureFlags = prevAttrs.configureFlags or [ ] ++ [
-              " --program-prefix=layeredImageWithFakeRootCommands-"
+              "--program-prefix=layeredImageWithFakeRootCommands-"
             ];
             doCheck = false;
             versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
