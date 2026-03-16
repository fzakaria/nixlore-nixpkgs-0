From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.3.0 -> 5.4.1
Date: Mon, 16 Mar 2026 06:52:20 +0000
Message-ID: <498277.c4065473076@nixpkgs.nixlore.dev>
In-Reply-To: <498277@nixpkgs.nixlore.dev>
References: <498277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498277#issuecomment-4065473076
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, `v5.4.1` was released. Can you please update the PR to use it?

Incoming...



> As far as I understand, we can just pass it via `services.davis.config`. But then it would be visible in the Nix source. Maybe @NickCao was suggesting to add an option similar to `services.davis.appSecretFile`, like `services.davis.apiKeyFile`.

This isn't strictly necessary, the module [already supports ](https://github.com/NixOS/nixpkgs/blob/b69297340b14da2b7597b0d131dbb028fb054eba/nixos/modules/services/web-apps/davis.nix#L117-L128)passing arbitrary config values as files using `_secret`

```nix
services.davis.config = {
...
  API_KEY._secret = config.my.api-key.file.path;
...
};
