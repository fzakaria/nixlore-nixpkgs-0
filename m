From: "bluemonk" <bluemonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Tue, 28 Apr 2026 08:53:07 +0000
Message-ID: <514206.c4333747504@nixpkgs.nixlore.dev>
In-Reply-To: <514206@nixpkgs.nixlore.dev>
References: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206#issuecomment-4333747504
X-GitHub-Login: bluemonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the bug report. 

Thanks to you for taking the time to review it.

> Good to see that `ProtectHome` works ;). 

Indeed 😎 

> If `ProtectHome` gets removed from the module it does impact all users that currently use a folder outside of home. Personally I would prefer that home stays protected. The most simple solution imo is to leave the module as is and use one of the two workarounds. That way all other users still benefit from `ProtectHome`.
> 
> But I'm curious what'd be your preferred solution.

I should mention that `ProtectHome` also prevents to download torrents in the home directory, so configuration options such as `Bittorrent.Session.TempPath` and `DefaultSavePath` do not work. Unfortunately qBittorrent does not raise an error, and just silently overwrites the configuration with the default values, making troubleshooting very difficult.

I do however agree with you and @fsnkty that preserving the status quo and keep home protected is more important, and this use case is maybe too uncommon to justify such a drastic change. In my case, I will simply change my configuration to point outside of the home directory.

Maybe we could document this behavior better, either in the options documentation, or by raising a warning if home paths are defined, so that it does not catch people by surprise.
