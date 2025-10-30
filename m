From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aerc: don't wrap `html-unsafe`
Date: Thu, 30 Oct 2025 13:18:58 +0000
Message-ID: <456991.patch.243ef836098e@nixpkgs.nixlore.dev>
In-Reply-To: <456991@nixpkgs.nixlore.dev>
References: <456991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456991/commits/243ef836098e828fb54e8c9180db9cd4c53535f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About 10 months ago[^1], this filter was replaced by a symlink to
`html`, which, in its turn, now acts differently based on its argv0

[^1]: https://git.sr.ht/~rjarry/aerc/commit/0d37fd74ce04aac966824a07a807dd64958935ac

(cherry picked from commit 3018c0f8e0178c923f0470417cc2685913298150)
---
 pkgs/by-name/ae/aerc/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index eece15445074..2c0e7597bbd1 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -75,13 +75,6 @@ buildGoModule (finalAttrs: {
           dante
         ]
       }
-    wrapProgram $out/libexec/aerc/filters/html-unsafe \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          w3m
-          dante
-        ]
-      }
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
