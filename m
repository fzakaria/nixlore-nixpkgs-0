From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.resolved: incorrectly generates the configuration file
Date: Thu, 25 Jun 2026 04:29:17 +0000
Message-ID: <480964.c4795881860@nixpkgs.nixlore.dev>
In-Reply-To: <480964@nixpkgs.nixlore.dev>
References: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964#issuecomment-4795881860
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latter. Though I'm not sure whether there's any documentation for how lists are transformed into values for systemd's configuration options. I'm just expecting that lists are transformed as I described above.

We weren't sure if there is actually a difference between `DNS=` on multiple lines vs one `DNS=` with space-separated values. The documentation suggests the latter is the only correct option, but I think we had reason to believe it was actually fine either way. My memory on the issue is hazy at this point though.

It does seem [that the fix was wrong though](https://github.com/NixOS/nixpkgs/pull/480872/changes#r3471868858), @mweinelt.

> I've just upgraded to 26.05 and got hit by this. Setting services.resolved.settings.Resolve.FallbackDNS = [ ] does not clear it in /etc/systemd/resolved.conf like it did prior. You have to set FallbackDNS = null.
>
> This is going to catch people out as unless you check it manually you are unlikely to notice.

Hm, this is a fair point. Not sure what to do about it at this point.
