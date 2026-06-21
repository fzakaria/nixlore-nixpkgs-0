From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib.cli.toGNUCommandLine: beta reduce mkList for free
Date: Sun, 21 Jun 2026 20:23:22 +0000
Message-ID: <534026.patch.646409453c90@nixpkgs.nixlore.dev>
In-Reply-To: <534026@nixpkgs.nixlore.dev>
References: <534026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534026/commits/646409453c90b752eb8c2ff4bf9ee44203232fe3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 6edc207c6dfa..fe2a03a7beef 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -140,7 +140,7 @@ rec {
 
           mkBool ? k: v: optional v (mkOptionName k),
 
-          mkList ? k: v: concatMap (mkOption k) v,
+          mkList ? k: concatMap (mkOption k),
 
           mkOption ?
             k: v:
