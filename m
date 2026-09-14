From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:50:18 +0000
Message-ID: <543078.rc4009924223@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009924223
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
> @@ -59,6 +89,16 @@ in
>                type = types.listOf displayTarget;
>                default = [ ];
>              };
> +            display_exporters = lib.mkOption {

IIUC, there are some rules about the keys here, yes? They must be "backends"? And for `display_viewers` below, they must be "protocols"?

Suggestion: I would consider more explicit names for these, such as: `display_exporter_by_backend` and `display_viewer_by_protocol`. Alternatively, some comments explaining this might be nice.
