From: "Finn Landweber" <finn@landweber.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gittuf: 0.16.0 -> 0.18.0
Date: Sun, 15 Nov 2026 14:34:05 +0000
Message-ID: <588613.patch.519960e4403e@nixpkgs.nixlore.dev>
In-Reply-To: <588613@nixpkgs.nixlore.dev>
References: <588613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588613/commits/519960e4403e2d2a5f25cf45f4013cb2b65a48d0
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Go 1.27 needed
---
 pkgs/by-name/gi/gittuf/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index c64a299fcf94..2d96234503c2 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   git,
   gnupg,
   less,
@@ -10,18 +10,18 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gittuf";
-  version = "0.16.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "gittuf";
     repo = "gittuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DKtw10oer0INHh8JCdIRmrVQuPlCeOnAua6xsw7CEp0=";
+    hash = "sha256-a7vcC6oNcdowM+9J4I66qkFjPktzbwCv3IbsO1Me/dM=";
   };
 
-  vendorHash = "sha256-xdpU2wJELRFHhaNOwdPFQa13FxE/g4yimEmMQCdCNmw=";
+  vendorHash = "sha256-wydhdcmdrmo9Gezopt+gN1nPRGm/T2yPxjfLwcMGW14=";
 
   ldflags = [ "-X github.com/gittuf/gittuf/internal/version.gitVersion=${finalAttrs.version}" ];
 
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
   ];
   checkFlags = [ "-skip=TestLoadRepository|TestSSH" ];
 
-  postInstall = "rm $out/bin/cli $out/bin/sandbox"; # remove gendoc helper binaries
+  postInstall = "rm $out/bin/cli"; # remove gendoc helper binaries
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
