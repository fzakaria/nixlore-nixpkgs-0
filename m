From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 07 Mar 2026 22:51:31 +0000
Message-ID: <495303.c4017582825@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4017582825
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool I'm glad the picture is getting clearer. For me too TBH.

>  i think i'd be fine with either of the three for now, tho on the first one it'd be good to document fragility issues still.

I want to make clear that this PR implements just the contract. The consumer and provider agree on the options so they fit together but nothing forces this to be true apart from humans reviewing the code. I say that but the generic test ensures the provider has the correct options and using the `hardcodedsecret` provider in the `stash` NixOS test makes sure the consumer has the correct options too.

What the other 2 PRs do is propose an implementation for a system which do force the consumer and provider to have the same options. The first PR tried that by (ab?)using the module system and the second by resorting to traditional functions. But this system which forces the option is not necessary per say for contracts to exist, as we can see in this PR.

Seeing how the tests here do still make sure the options are correct, it seems the 2 other PRs are less necessary than I initially thought. I mean what those 2 PRs really add is a way to not need to define those options everywhere since they are the same across all consumers and providers. But will this really be necessary in practice? I don't know.

> having the name mention files i would consider as helping clarify scope, yeah.

I did just update the PR title and will update the code shortly.
