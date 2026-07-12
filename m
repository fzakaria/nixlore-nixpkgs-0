From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gittuf: modernize
Date: Sun, 12 Jul 2026 18:15:01 +0000
Message-ID: <541131.patch.64d7f12bd564@nixpkgs.nixlore.dev>
In-Reply-To: <541131@nixpkgs.nixlore.dev>
References: <541131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541131/commits/64d7f12bd564f759ee043f1759473c610199c3e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 744b91139e0b2b3bdd6c9f84bc14d98fd42d31be)
---
 pkgs/by-name/gi/gittuf/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index a78ddb8d614c..147f39266e07 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "gittuf";
     repo = "gittuf";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VWbM7y9XCs/pANJtPa3MDbDhuEtVQ97X5Cyo6yY0Rd8=";
   };
 
@@ -23,21 +23,21 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-X github.com/gittuf/gittuf/internal/version.gitVersion=${finalAttrs.version}" ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeCheckInputs = [
     git
     gnupg
     less
     openssh
   ];
-  checkFlags = [
-    "-skip=TestLoadRepository"
-    "-skip=TestSSH"
-  ];
+  checkFlags = [ "-skip=TestLoadRepository|TestSSH" ];
 
   postInstall = "rm $out/bin/cli $out/bin/sandbox"; # remove gendoc helper binaries
 
   meta = {
-    changelog = "https://github.com/gittuf/gittuf/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/gittuf/gittuf/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Security layer for Git repositories";
     homepage = "https://gittuf.dev";
     license = lib.licenses.asl20;
