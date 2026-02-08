From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 19:32:17 +0000
Message-ID: <478109.rc2779730090@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720782908@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720782908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779730090
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -96,6 +97,8 @@ in
>          requiredSystemFeatures = [
>            "nixos-test"
>          ]
> +        # Containers use systemd-nspawn, which requires pid 0 inside of the sandbox.
> +        ++ lib.optional (builtins.length (lib.attrNames containers) > 0) "uid-range"

From what I know about `uid-range` this requires the cgroups xp. Did cppnix fix their support for it after we reverted it over in nixos/infra@ae6761b9fea22ac802ead7757d034665cb4e795e?

And per the discussion on Matrix apparently also blocked on https://github.com/NixOS/nixpkgs/pull/404864
