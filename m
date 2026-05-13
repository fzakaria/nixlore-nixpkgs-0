From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/artifacts: fix parser error in test
Date: Wed, 13 May 2026 02:20:57 +0000
Message-ID: <519619.patch.70b066f85aba@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/70b066f85abad81abbc82fac042d236e015996b2
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/artifacts/store-leak-rejected.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/artifacts/store-leak-rejected.nix b/nixos/tests/artifacts/store-leak-rejected.nix
index 9beb7d6ea94b..6bb9a1595761 100644
--- a/nixos/tests/artifacts/store-leak-rejected.nix
+++ b/nixos/tests/artifacts/store-leak-rejected.nix
@@ -32,7 +32,7 @@ pkgs.runCommand "store-leak-rejected" {} ''
       if failingAssertions == [] then
         ''echo "ERROR: No assertion fired for store-path secret"; exit 1''
       else
-        ''echo "Store-leak assertion correctly fired: ${builtins.head failingAssertions |> a: a.message}"; touch $out''
+        ''echo "Store-leak assertion correctly fired: ${(builtins.head failingAssertions).message}"; touch $out''
   else
     # If evaluation itself failed, that's also acceptable — the assertion
     # abort prevented the config from being built.
