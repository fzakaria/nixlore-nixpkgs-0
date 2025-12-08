From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 08 Dec 2025 11:02:58 +0000
Message-ID: <452275.c3626349870@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3626349870
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apologies if I missed it in the numerous comments but why not reuse/override the existing nixpkgs grammars ?

Perfectly reasonable question! I also can't remember if it was addressed somewhere in comments, however my rationale was that:
- I'm not sure that all the grammars [listed upstream](https://github.com/helix-editor/helix/blob/master/languages.toml) are currently packaged (yeah we could package and maintain them)
- In upstream the exact versions are locked using revisions so it made sense to me to use the same versions

However looking at the [upstream grammars derivations](https://github.com/helix-editor/helix/blob/master/grammars.nix) again I realized that `builtins.fromTOML` doesn't cause an IFD so it would be legit using the same approach here avoiding the burden of the generated json...I think I confused yaml (which would require an IFD) with toml.

At this point perhaps parsing the toml would be cleaner, what do you think?

EDIT: I just remembered why I chose the json approach, not to avoid IFDs but because relying on the builtin fetchers (which aren't derivations) would make everything very slow. I know it's also discouraged/forbidden in nixpkgs.
