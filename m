From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 04:34:30 +0000
Message-ID: <481484.c3766349058@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3766349058
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I did some testing and here are my findings.

Having DNS options underneath the `Domains` section doesn't do anything special. It still behaves the same way as if it was appended above.

Since they are appended normally, I removed the MSU specific servers and it still worked. This was because `Domains=~msu.edu` was set. Turns out my NextDNS configuration was not being applied in all instances, only ~msu.edu instances since that was the domain set. Changing to `Domains=~.` sets these DNSs to be used globally. This worked so I didn't even need to use DNS delegation.

I still did attempt DNS delegation when I had no domains set with:
```nix
environment.etc."systemd/dns-delegate.d/msu.dns-delegate".text = ''
  [Delegate]
  Domains=~msu.edu
  DNS=35.8.0.7 35.8.0.8 35.8.0.9
'';
```
However that didn't really seem to do much, although I might have been using it incorrectly. It did show up in the `resolvectl status` output though so it was definitely detected. In the end I went with just using `Domains=~.` since that is working now. I'll have to test on campus WiFi to see if the problem still persists, but as of now I think it is fixed (I just wasn't using NextDNS servers, but rather random ones).

Thanks for the help!

**Update:**
Also had to add `~msu.edu` to the domains to make MSU sites work on campus WiFi. Very confused since I already had `~.` which should cover everything.
