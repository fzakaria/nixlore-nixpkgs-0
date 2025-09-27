From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: add X-IgnoreStartFailure Unit option
Date: Sat, 27 Sep 2025 07:14:44 +0000
Message-ID: <446295.c3341333000@nixpkgs.nixlore.dev>
In-Reply-To: <446295@nixpkgs.nixlore.dev>
References: <446295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446295#issuecomment-3341333000
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe we need custom code here; systemd already supports a similar special prefix in `Exec*`: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Command%20lines

> If the executable path is prefixed with "-", an exit code of the command normally considered a failure (i.e. non-zero exit status or abnormal exit due to signal) is recorded, but has no further effect and is considered equivalent to success.

But generally if the system is failing to live-switch, `nixos-rebuild boot` and rebooting is a much safer option, especially if some key components have been upgraded.

And. Even _if_ we wanted to implement a custom systemd unit option somehow, we should have a proper NixOS option (i.e. outside of `unitConfig`) rather than a magic string that's easy to mistype.
