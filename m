From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Mon, 24 Nov 2025 15:42:54 +0000
Message-ID: <464322.c3571460356@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3571460356
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

I'd like to get a complete review on this, but I may not be able to get to it for a few days. Here are some things to consider in the meantime:

1. Ideally, every rule is controlled by an option in `pamOpts` so that the rules can be easily controlled per PAM service. The default for that option can be tied to the value of the top-level option.

2. Which PAM services should have `pam_umask`? Is it all of them, or just `login`, or some other set? How do other distros do it?

3. I'd like to continue the discussion in https://github.com/NixOS/nixpkgs/issues/346922 about rollout options. I'm wondering if it's better to enable `pam_umask` by default, but switch the default umask setting. I need to learn more about how umask is typically configured and used.
