From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nrfutil: guard nrfutil-completion as optional on all platforms
Date: Mon, 23 Feb 2026 14:24:15 +0000
Message-ID: <493341.patch.9622c17b1825@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341/commits/9622c17b1825181296a8c21d28e569973b0fdd37
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid eval errors by guarding nrfutil-completion
on 'platformSources.packages ? nrfutil-completion';
build now succeeds on every supported platform.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Assisted-by: openai/gpt-5.6-sol-fast via OpenCode
---
 pkgs/by-name/nr/nrfutil/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 4507cde233f4..1db91763847e 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -98,8 +98,8 @@ let
       (
         [
           "nrfutil"
-          "nrfutil-completion"
         ]
+        ++ lib.optional (platformSources.packages ? nrfutil-completion) "nrfutil-completion"
         ++ extensions
       );
 
@@ -151,9 +151,11 @@ symlinkJoin {
     ''
       wrapProgram "$out"/bin/nrfutil ${wrapProgramArgs}
 
-      installShellCompletion --cmd nrfutil \
-        --bash $(realpath "$out"/share/nrfutil-completion/scripts/bash/setup.bash) \
-        --zsh $(realpath "$out"/share/nrfutil-completion/scripts/zsh/_nrfutil)
+      ${lib.optionalString (platformSources.packages ? nrfutil-completion) ''
+        installShellCompletion --cmd nrfutil \
+          --bash $(realpath "$out"/share/nrfutil-completion/scripts/bash/setup.bash) \
+          --zsh $(realpath "$out"/share/nrfutil-completion/scripts/zsh/_nrfutil)
+      ''}
     '';
 
   passthru =
