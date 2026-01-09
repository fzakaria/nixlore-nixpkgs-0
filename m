From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 13.0.3 -> 13.0.4, forgejo-lts: 11.0.8 -> 11.0.9
Date: Fri, 09 Jan 2026 17:43:15 +0000
Message-ID: <478103.r3644957044@nixpkgs.nixlore.dev>
In-Reply-To: <478103@nixpkgs.nixlore.dev>
References: <478103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478103#pullrequestreview-3644957044
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following patch should be all that's needed to unblock the go test and by proxy this PR:

```diff
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index a2978255d517..f3eff48d9700 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -114,6 +114,9 @@ buildGoModule rec {
     getGoDirs() {
       make show-backend-tests
     }
+
+    # TestRunHookPrePostReceive (cmd/hook_test.go) needs .git to pass
+    git init
   '';
 
   checkFlags =

```

Feel free to pass ~~`--branch`~~ `-b` and a branch name to `git init`, if you don't like the default `git init` master branch deprecation warning (a yellow hint).

Other than that, looks good to me. VM tests pass as well.

Thanks!
