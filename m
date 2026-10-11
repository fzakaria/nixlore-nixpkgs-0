From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 11 Oct 2026 11:05:51 +0000
Message-ID: <564869.c6108363498@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-6108363498
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with upstream on Discord and this is what they said regarding `app_secrets.json`:

> The keys aren’t Apache-2.0, and they aren’t redistributable. They’re registered to the Music Assistant project and only licensed for our official builds (the container image, the python wheel and the Home Assistant app), so please treat them as unfree and don’t ship them. Builds from source can use their own keys through `MASS_APP_VAR_<NAME>` environment variables, or a JSON file that `MASS_APP_VARS_FILE` points to. Some services can’t be used that way (Qobuz, Tidal), and Spotify limits apps people register themselves.
>
> We are brewing on a few ideas on how to fix this in the future but until then this is what it is.
> What I can do at least is make a few changes to the code so Spotify can work with a custom key (although limited) and hide the providers that are missing a key.

Full conversation: https://discord.com/channels/753947050995089438/1558435865645158440/1558528613995773953

IANAL, but I believe what we're doing here does not could as redistribution since it is fetched directly from their GitHub releases, right?

EDIT: they updated their repo:
- https://github.com/music-assistant/server/pull/6840
- https://github.com/music-assistant/server/pull/6851
