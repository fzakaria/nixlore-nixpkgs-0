From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia: ensure canExecute when installing shell completions
Date: Fri, 21 Aug 2026 12:43:08 +0000
Message-ID: <555049.patch.480b0208dcd6@nixpkgs.nixlore.dev>
In-Reply-To: <555049@nixpkgs.nixlore.dev>
References: <555049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555049/commits/480b0208dcd609cbaf794260e824e72493c19d25
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noctalia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 94f7de1874a5..cd253f686ae0 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd noctalia \
       --bash <($out/bin/noctalia completions bash) \
       --fish <($out/bin/noctalia completions fish) \
