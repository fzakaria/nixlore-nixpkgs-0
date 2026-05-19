From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] requireFile: set `unfree` license by default
Date: Tue, 19 May 2026 21:44:18 +0000
Message-ID: <515536.c4492310538@nixpkgs.nixlore.dev>
In-Reply-To: <515536@nixpkgs.nixlore.dev>
References: <515536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515536#issuecomment-4492310538
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a cursory look at our in-tree usages of `requireFile` and with the exception of `rcu`, I didn't notice any usages where setting `meta.license` to `unfree` would be incorrect. This is also consistent with the [`requireFile` docs](https://nixos.org/manual/nixpkgs/unstable/#requirefile):

> This function should only be used by non-redistributable software with an unfree license that we need to require the user to download manually. It produces packages that cannot be built automatically.

So I think setting `unfree` as the default license for `requireFile` derivations is a good idea, with the caveats that:

- This can be considered a breaking change, so merging this after branch-off would probably be best.
- IIUC, given the typical `allowUnfreePredicate` usage (checking against a list of allowed unfree packages), users will need to add one more item to their list of allowed unfree packages per consumed `requireFile` derivation (if it doesn't override `meta.license` to be a free license). On the other hand, this classification can be considered more accurate.

I pushed an update to the PR that sets `meta.license` to `unfree` by default for `requireFile` derivations and overrides this default for `rcu`.
