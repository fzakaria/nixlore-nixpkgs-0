From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Tue, 01 Dec 2026 18:53:08 +0000
Message-ID: <591420.c7321741976@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#issuecomment-7321741976
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc we want a static user, otherwise we have to take the performance penalty of chown-ing the database every time the unit is started

Oh thanks! I didn't realize that was the reason. I didn't expect that there would be any significant cost (over the costs of other hardening features the service uses like setting up namespaces). I kind of assumed that there was just some kind of uid/gid mapping instead of an explicit chown on each file.

Though, wIth the current implementation, there's also the cost of the ensuring that the user & group exist at activation time: https://github.com/NixOS/nixpkgs/blob/b770fc93e7137ce682fc270a531095fbcc213ac7/nixos/modules/config/users-groups.nix#L885-L903

It's a different kind of cost. I'd generally lean towards moving things out of activation and into systemd scripts & configuration. It's not too big of a deal to me though if this doesn't get merged. I just thought that these options seemed unnecessary.
