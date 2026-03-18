From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 00:44:54 +0000
Message-ID: <500271.c4078902342@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4078902342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can see, the services.dovecot2.sieve.* options are still around

I haven't looked at sieve in 2.4 yet, so this is my opinion based on the 2.3 situation:

I looked at setting them natively in settings and was surprised at how much plumbing is necessary for sieve. E.g. the `pipe_bins` require a link farm, the `scripts` are copied to specific paths below /var/lib/dovecot/sieve in `preStart` with knowledge like the following for which I have doubts that people will get them right easily.

```
      # When copying sieve scripts preserve the original time stamp
      # (should be 0) so that the compiled sieve script is newer than
      # the source file and Dovecot won't try to compile it.
```


Not all of them are as simple as `extensions`, `globalExtensions` and `plugins`, so I wonder what good balance we can achieve here.
