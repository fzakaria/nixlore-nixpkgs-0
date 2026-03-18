From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 03:27:19 +0000
Message-ID: <500271.c4079370435@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4079370435
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked at sieve in 2.4 yet

FWIW Sieve/IMAPSieve is fine in 2.4 with just the settings options for what I'm using it for minus sieve.pipeBins, see for example [my configuration](https://git.dblsaiko.net/systems/tree/configurations/polaris/dovecot.nix#n120). They added [sieve_script_bin_path](https://doc.dovecot.org/main/core/plugins/sieve.html#sieve_script_bin_path) which is really nice (and also works correctly now as opposed to when 2.4 initially released). I haven't used sieve.scripts before but considering I copied what it was doing wrt the file copying when I added imapsieve.mailbox and that isn't necessary anymore, that should also be fine for 2.4. I think pipeBins is the only thing worth keeping for 2.4.

> The `enableImap`, `enablePop3`, `enableLmtp` options can go, too.

Good point, they add nothing of value now. Away they go.

> I have strong opinions about `enablePAM` too, if you want to hear them.

Sure, what about it?
