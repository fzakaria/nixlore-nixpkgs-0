From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 17:01:34 +0000
Message-ID: <537261.c4878194390@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4878194390
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
I like this idea!

To me the goal of nixos modules is to abstract the complicated and/or boring things to make the deployment of services easier.
Pretty much everyone will need to import their secrets to use mas, so let's make it as easy as possible!

I think the current approach is good (and i already use it on my own server), but it still feels like an incomplete solution: it is just a little wrapper around systemd LoadCredential feature and the end user still needs to refer to the secrets using the full /run/credentials path (or $CREDENTIALS_DIRECTORY with the envsubst), not ideal.

If we manage to find a way to automatically import _file attrs as credentials and make it transparent (possibly gated behind an autoLoadCredentials option), it would be the best option imo (as in the most straightforward for the user of the module).
