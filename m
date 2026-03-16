From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Mon, 16 Mar 2026 15:59:22 +0000
Message-ID: <488676.c4068751862@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4068751862
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, massive thanks for pushing this forward @Prince213!

> Considering the complexity that has since appeared in this change set due to the upstream configuration changes that can just be avoided (read: pushed onto the user lol) when doing RFC42 first, maybe it would have been smarter to suggest the other way around, but I evidently didn’t have the necessary foresight to do so. Neither did I anticipate that it would take this long and multiple people to have to take up this work, I assumed it would let the version upgrade pass faster without the bikeshedding on the RFC42 options.

I was catching up and getting the exact same idea - spending a bunch of time fixing the module for 2.4 to then immediately introduce an RFC42-style settings option seems counterproductive

so if I'm reading this right the current plan is as follows:

- do package updates here, leave `services.dovecot.package` on 2.3 for now
- introduce RFC42-style settings option (thanks for the rebase @dblsaiko, I have a few changes that have been sitting on my laptop for a while, I'll figure out a way to get them in your PR ~tomorrow evening)
- somewhere around 26.11: switch `services.dovecot.package` to 2.4 & deprecate old module options
