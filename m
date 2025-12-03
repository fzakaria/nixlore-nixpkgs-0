From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: update settings example
Date: Wed, 03 Dec 2025 19:42:32 +0000
Message-ID: <467564.rc2586389793@nixpkgs.nixlore.dev>
In-Reply-To: <467564.patch.be4eefc5c55d@nixpkgs.nixlore.dev>
References: <467564@nixpkgs.nixlore.dev> <467564.patch.be4eefc5c55d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467564#discussion_r2586389793
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -340,7 +340,7 @@ in
>              };
>              mailer = {
>                ENABLED = true;
> -              MAILER_TYPE = "sendmail";
> +              PROTOCOL = "sendmail";
>                FROM = "do-not-reply@example.org";
>                SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";
>              };

This module does not support `sendmail`[^1][^2]. Sure, `MAILER_TYPE` has been deprecated since ever, but updating the example to use `PROTOCOL` instead is still misleading.

IMHO we should either make this example not show an unsupported feature or maybe even go as far as scrapping most of the example entirely.

[^1]: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-3226057640
[^2]: https://github.com/NixOS/nixpkgs/pull/414965
