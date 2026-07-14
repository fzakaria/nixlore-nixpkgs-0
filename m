From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codechecker-server: init
Date: Tue, 14 Jul 2026 01:10:55 +0000
Message-ID: <541618.rc3575374204@nixpkgs.nixlore.dev>
In-Reply-To: <541618.rc3575328423@nixpkgs.nixlore.dev>
References: <541618@nixpkgs.nixlore.dev> <541618.rc3575328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541618#discussion_r3575374204
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/codechecker-server.nix b/nixos/modules/services/misc/codechecker-server.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +        stateDir = lib.mkOption {
> +          type = lib.types.path;
> +          default = "/var/lib/codechecker-server";
> +          description = "";
> +        };
> +
> +        verbosity = lib.mkOption {

This is just for the web service. Most people probably want to use `info` here, but the other levels are good for e.g. debugging.

Scans are done with `CodeChecker check` or `CodeChecker analyze` and the resulting data can be either viewed on the CLI using the `CodeChecker` tool or you can upload it to the web service.

Sorry for missing descriptions. Will add them soon(ish).
