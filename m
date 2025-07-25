From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: use notify-reload for sshd
Date: Fri, 25 Jul 2025 18:01:45 +0000
Message-ID: <427620.c3119826467@nixpkgs.nixlore.dev>
In-Reply-To: <427620@nixpkgs.nixlore.dev>
References: <427620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427620#issuecomment-3119826467
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=notify-reload` is definitely supported for socket-activated units.
And it's probably even more useful for services started during system runtime, because `notify` allows systemd to report "starting" vs "ready".

But OpenSSH doesn't call the notify function when running with `-i`: code [here](https://github.com/openssh/openssh-portable/blob/550d2a4a66c50f7641563a63b900761d99efb24a/sshd.c#L1848) (notify is called in the `platform_post_listen` function). So this is an OpenSSH quirk.
