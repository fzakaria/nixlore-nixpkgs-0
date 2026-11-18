From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.elpaca: fix updateScript
Date: Wed, 18 Nov 2026 19:28:42 +0000
Message-ID: <590034.patch.0685f43432c2@nixpkgs.nixlore.dev>
In-Reply-To: <590034@nixpkgs.nixlore.dev>
References: <590034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590034/commits/0685f43432c279c0fef71be202eca5c2bde0af5a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was no tag when updateScript was added.  It turns out that
upstream uses v as a tag prefix.
---
 .../emacs/elisp-packages/manual-packages/elpaca/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
index e8059ff3c5a2..30dbcff62663 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -19,7 +19,7 @@ melpaBuild {
 
   nativeBuildInputs = [ git ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     homepage = "https://github.com/progfolio/elpaca";
