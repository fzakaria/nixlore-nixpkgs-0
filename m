From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Fri, 27 Feb 2026 20:30:49 +0000
Message-ID: <450453.c3974955643@nixpkgs.nixlore.dev>
In-Reply-To: <450453@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#issuecomment-3974955643
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`settingsFile` should at least be changed to `settingsPath` to match what the setting actually does (the distinction is important for sandboxing). https://docs.searxng.org/src/searx.settings.html

Either that or `settingsFile` can be copied to runDir just like the generated settings file, but then favicon and limiter settings would have to go through the module. I'll go with the option rename for now because that doesn't remove flexibility.
