From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Fri, 31 Jul 2026 15:13:33 +0000
Message-ID: <541149.rc3691404106@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc3666977730@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc3666977730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3691404106
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -48,20 +60,26 @@ in
> [...]
> +      type = types.nullOr types.port;
>        default = 22070;
>        description = ''
>          Port to listen on for serving the relay status API. This port should be
>          added to `networking.firewall.allowedTCPPorts`.
> +
> +        Set `statusPort` and `statusListenAddress` to `null` to disable the
> +        status API.

> I don't know, but I have changed all the config references in the file's documentation to use `{option}`.

Without manual testing, I do not remember whether `{option}` supports relative options:

> ```
> {option}`statusPort` and {option}`statusListenAddress`
> ```

I suppose it must refer to the absolute option path:

> ```
> {option}`syncthing.services.statusPort` and
> {option}`syncthing.services.statusListenAddress`
> ```

I may be wrong on this.
