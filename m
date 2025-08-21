From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Thu, 21 Aug 2025 14:40:13 +0000
Message-ID: <435587.c3210890981@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3210890981
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the example in the log note that an entire interactive session was killed together with editor and shells just to kill a single proces. There's a useful workaround by running the same program like so

    systemd-run --scope --property=MemoryLimit=10000M  nix-env -qa

this limits the crash to the nix-env process and in my case allows the nix-env to run to completion on the second retry.
