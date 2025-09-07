From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: allow to specify http_external_url for http_file_share module
Date: Sun, 07 Sep 2025 21:22:39 +0000
Message-ID: <440660.rc2328851271@nixpkgs.nixlore.dev>
In-Reply-To: <440660.rc2328850190@nixpkgs.nixlore.dev>
References: <440660@nixpkgs.nixlore.dev> <440660.rc2328850190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440660#discussion_r2328851271
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -596,7 +601,17 @@ let
>          ${lib.optionalString (cfg.httpFileShare.http_host != null) ''
>            http_host = "${cfg.httpFileShare.http_host}"
>          ''}
> -        ${settingsToLua "  http_file_share_" (cfg.httpFileShare // { domain = null; })}
> +        ${lib.optionalString (cfg.httpFileShare.http_external_url != null) ''
> +          http_external_url = "${cfg.httpFileShare.http_external_url}"
> +        ''}

Ordering is not important, but there shouldn't be `http_file_share_` prefix which is added to all freeform settings.
