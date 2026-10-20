From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: RFC 42 settings, deprecate old schema version
Date: Tue, 20 Oct 2026 09:32:36 +0000
Message-ID: <568438.c6287926623@nixpkgs.nixlore.dev>
In-Reply-To: <568438@nixpkgs.nixlore.dev>
References: <568438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568438#issuecomment-6287926623
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use `lib.mkRenamedOptionModule` initially, but that function is for mapping 1 old value to 1 new value. In this case we're mapping 2 old values to 1 new value.
There's `lib.mkMergedOptionModule` that maps n old values to 1 new value, it looked good for this use case.
But with the previous design decision which only sets the port and host if the setting was *manually changed* (`if (cfg.settings  != null) then ... else ...`), `lib.mkMergedOptionModule` would have broken more user configs by setting the default port for people who configured in the the web UI if my understanding is correct.

This null default and null check shenanigans is kept for compatibility with the imperative config, I'm not a fan of that but I'm sure it's useful for some people, so didn't want to remove it.

Can you explain how did it break your config?
My guess is you reference `config.services.adguardhome.port` (or `.host`) in your config which previously returned a port or host and now returns null, if unset.
I wanted to avoid having the same default values, because that way checking for the change doesn't work if the user explicitly sets the default value, but after a second thought this is probably a better option.
