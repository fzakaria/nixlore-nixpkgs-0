From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Mon, 09 Feb 2026 23:08:50 +0000
Message-ID: <484658.c3874353497@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#issuecomment-3874353497
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the option should be specific to this module only, since the /etc/hosts dir is not just for blocklist only, but also mapping known hosts for other reasons. Thus, I do not think it makes sense to include this file at a higher level module.

That's actually a fair point; I understand that the semantics wouldn't make sense since `/etc/hosts` is a lot more than just a fancy blocklist. I do still think there's more value in having it affect the final generation of the host file, especially for `networking.hostFiles` like you've alluded to, but I have to admit it's a topic that would need more discussion. Not fair to block this PR on that basis.

I suppose overall the PR is adding a nice little bonus. I do wonder if these options, both `whitelist` and `whitelistRegex`, would have been better suited as overrides to the original `stevenblack` package. The problem with that is it would've made the feature a hidden, obscure mechanism of the derivation. Having it as a module option practically advertises that the feature exists, and as a result more people are likely to spot and use it.

I've given the code a cursory look, and things look good. I'll spin it up on my machine and give it a quick test to ensure the final entries are correctly erasing what they should be, then I'll give my approval.
