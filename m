From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstableGitUpdater: pass --print-changes to update-source-version
Date: Fri, 13 Feb 2026 11:41:54 +0000
Message-ID: <490004.rc2803791182@nixpkgs.nixlore.dev>
In-Reply-To: <490004.rc2803125700@nixpkgs.nixlore.dev>
References: <490004@nixpkgs.nixlore.dev> <490004.rc2803125700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490004#discussion_r2803791182
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix

Nice catch!

I changed pushd/popd because that was needed for my simple use case.
I planed to find more of those things to fix before opening this PR but somehow I forgot it😅.

All of unrelated stdout have been redirected to stderr now.  PTAL.

---

There is no need to redirect git output.

The diff of my last force push is

```diff
@@ -135,11 +135,11 @@ let
               last_tag="0"
           fi
           if [[ -n "$tag_prefix" ]]; then
-              echo "Stripping prefix '$tag_prefix' from tag '$last_tag'"
+              echo "Stripping prefix '$tag_prefix' from tag '$last_tag'" >&2
               last_tag="''${last_tag#"''${tag_prefix}"}"
           fi
           if [[ -n "$tag_converter" ]]; then
-              echo "Running '$last_tag' through: $tag_converter"
+              echo "Running '$last_tag' through: $tag_converter" >&2
               last_tag="$(echo "''${last_tag}" | ''${tag_converter})"
           fi
       else
```
