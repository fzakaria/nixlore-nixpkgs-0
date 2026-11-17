From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Tue, 17 Nov 2026 15:01:44 +0000
Message-ID: <589462.c6951797609@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-6951797609
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nullcubee "Fixed" the maintainer situation :see_no_evil:

Thanks for getting this option addition started! :)

Like stated by you, it would be better to separate config and secrets. That this isn't easily done (so far) is one important reason why i didn't yet try to add this. That should be the end goal and i wanted to avoid having to modify our config options shortly after introducing them or having to support two ways of configuring this long term.

I currently see two ways to achieve this separation:

1. Work with upstream and figure out a solution for supplying `mail_password` and `token` in an ideally https://systemd.io/CREDENTIALS/ compatible way. (preferred)
2. Run, for example in ExecStartPre, a script which replaces some placeholders values with the actual secrets read from a file. (quite a workaround and shouldn't be the long term solution)
