From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 11 Dec 2025 21:48:14 +0000
Message-ID: <452275.c3643922655@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3643922655
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that all the grammars [listed upstream](https://github.com/helix-editor/helix/blob/master/languages.toml?rgh-link-date=2025-12-08T11%3A02%3A58Z) are currently packaged (yeah we could package and maintain them)

I understand the reasoning which I think happened in several subsystems. In practice, seems like editors converge on the same grammars. The ecosystem is dynamic, there are forks, sometimes 2 grammars for a same language but in general it's one. 
I think it would be best to have top-level grammars reused by the various editors.

> In upstream the exact versions are locked using revisions so it made sense to me to use the same versions

It totally makes sense to pin those versions on a per-editor basis (since these are tied to the editor queries and all). My hypothesis is that it's easier to override/pin top-level grammars on a per-editor basis rather than have each editor with its own code to build the grammar.

Nb: I am trying to get this in https://github.com/NixOS/nixpkgs/pull/408414 so you might want to wait for that to be merged first.
