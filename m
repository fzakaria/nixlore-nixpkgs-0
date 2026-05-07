From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/sources: remove absolute path literals
Date: Thu, 07 May 2026 10:19:08 +0000
Message-ID: <514226.c4396246941@nixpkgs.nixlore.dev>
In-Reply-To: <514226@nixpkgs.nixlore.dev>
References: <514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514226#issuecomment-4396246941
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand the issue. Can you provide a minimal example where the old `absolutePath` and new `absolutePath` produce different results?

For the inputs `base = "/Users/rebmit/Projects/nixpkgs/.git/worktrees/master", path = "../.."`, the old implementation returns `"/Users/rebmit/Projects/nixpkgs/.git"` while the new implementation returns `"/Users/rebmit/Projects/nixpkgs/.git/worktrees/master/../.."`.

```
nix-repl> lib.commitIdFromGitRepo ./.git
error:
       … while calling the 'throw' builtin
         at /Users/rebmit/Projects/nixpkgs/master/lib/sources.nix:298:31:
          297|     in
          298|     commitIdOrError.value or (throw commitIdOrError.error);
             |                               ^
          299|

       error: Could not find /Users/rebmit/Projects/nixpkgs/.git/worktrees/master/HEAD in /Users/rebmit/Projects/nixpkgs/.git/worktrees/master/../../packed-refs
```
