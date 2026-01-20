From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Tue, 20 Jan 2026 13:04:46 +0000
Message-ID: <478575.rc2708270482@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.f55d624a637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2708270482
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,64 @@
> [...]
> +    {
> +      passthru = passthru // {
> +        inherit
> +          buildNumber
> +          product
> +          libdbm
> +          fsnotifier
> +          ;

At this layer, these arguments are _only_ used to populate `passthru`. I understand the motivation to avoid duplicating the passthru wiring in both `linux.nix` and `darwin.nix`, but it does mean this wrapper needs to be aware of arguments it otherwise doesn't consume. That's a bit of an abstraction leak: ideally each layer would fully own the arguments it accepts.

That said, this isn't something introduced by this change. I'm happy to defer that to a follow-up.

Stepping back, `builder/default.nix` itself _is_ fairly thin, and it's worth reconsidering whether this level of indirection is buying us much at all.
