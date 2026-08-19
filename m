From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdd: fix bash completions typo
Date: Wed, 19 Aug 2026 09:22:54 +0000
Message-ID: <554236.patch.d6d1605102bd@nixpkgs.nixlore.dev>
In-Reply-To: <554236@nixpkgs.nixlore.dev>
References: <554236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554236/commits/d6d1605102bd3d7176c7c9d11d0b6fc77a33aedb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdd/package.nix b/pkgs/by-name/pd/pdd/package.nix
index 41dbd38ece0d..fd77a4851021 100644
--- a/pkgs/by-name/pd/pdd/package.nix
+++ b/pkgs/by-name/pd/pdd/package.nix
@@ -17,11 +17,16 @@ python3Packages.buildPythonApplication rec {
   };
 
   postPatch = ''
+    # Fix typo (https://github.com/jarun/pdd/pull/33)
+    substituteInPlace Makefile --replace-fail \
+      'bash-completion/compilations/pdd' \
+      'bash-completion/completions/pdd'
+
     patchShebangs auto-completion/zsh/zsh_completion.py
   '';
 
   preInstall = ''
-    mkdir -p $out/share/bash-completion/compilations
+    mkdir -p $out/share/bash-completion/completions
     mkdir -p $out/share/zsh/site-functions
     mkdir -p $out/share/fish/vendor_completions.d
   '';
