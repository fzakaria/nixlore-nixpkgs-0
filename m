From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 14:41:19 +0000
Message-ID: <478109.rc2867529328@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720782908@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720782908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867529328
X-GitHub-Login: Ma27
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

> And per the discussion on Matrix apparently also blocked on #404864

@mweinelt Is it though? Yes, nsresourced et al. would be nice because AFAIU we could have unprivileged interactive tests than outside of the sandbox, the functionality is actually OK inside the sandbox and we already have debugging tools for interactive debugging inside the sandbox that also work here.
