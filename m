From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alertmanager-ntfy: improve documentation about topic option
Date: Wed, 23 Jul 2025 13:58:57 +0000
Message-ID: <426956.rc2225710552@nixpkgs.nixlore.dev>
In-Reply-To: <426956.patch.0bb151420741@nixpkgs.nixlore.dev>
References: <426956@nixpkgs.nixlore.dev> <426956.patch.0bb151420741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426956#discussion_r2225710552
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix
> @@ -53,6 +53,11 @@ in
> [...]
>                  description = ''
> +                  __Note:__ it is recommended to set this option to an empty string
> +                  and set the actual topic via
> +                  [](#opt-services.prometheus.alertmanager-ntfy.extraConfigFiles) since
> +                  the `topic` in `ntfy.sh` is essentially a password.
> +
>                    The topic to which alerts should be published.
>                    Can either be a hardcoded string or a gval expression that evaluates to a string.

nit: I would probably put the note below the actual description, but I guess that's a matter of taste.

2nd nit: The `topic` is only like a password if you are using an open/public instance. However, if you need to authenticate to publish or subscribe to a topic, you don't have to keep the topic name a secret.
