From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: add meilisearch support
Date: Mon, 19 Jan 2026 11:00:27 +0000
Message-ID: <481465.rc2704270271@nixpkgs.nixlore.dev>
In-Reply-To: <481465.rc2704173806@nixpkgs.nixlore.dev>
References: <481465@nixpkgs.nixlore.dev> <481465.rc2704173806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481465#discussion_r2704270271
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -178,6 +194,13 @@ in
>            You can use https://www.librechat.ai/toolkit/creds_generator to generate these.
>          '';
>        }
> +      {
> +        assertion = cfg.meilisearch.enable -> meiliCfg.masterKeyFile != null;
> +        message = ''
> +          LibreChat meilisearch requires `services.meilisearch.masterKeyFile` to be set.
> +          You can generate a master key by running `openssl rand -base64 36`.

I added this instruction along with retrieving the pre-generated key in the meilisearch NixOS module.

After this change, I don't think we need to explicitly reference that the instructions can be found there and guide the user to set the option. Setting the option is already mentioned, so they should look up that option and read the description.
