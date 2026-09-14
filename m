From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 22:00:49 +0000
Message-ID: <543078.rc4009998212@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4009924223@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4009924223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009998212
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

Other questions I have (I'm just reading commit "nixos/test-driver: model display exporters and viewers" here, I suspect subsequent commits will answer this, but I also think commits should be able to stand alone)

1. I'm confused about what it means for a single machine to have multiple `display_viewers`. Is it in case it's running multiple x11 servers? Or could it be that we're running multiple display viewers for compatibility with multiple protocols? Ideally there would be a comment somewhere explaining this.
2. I'm unclear why we need to model things in terms of display exporter and display viewer. In web terms, it feels to me like talking about specific web servers and web browsers, rather than talking in terms of urls (which captures both a protocol, and details about how to connect). I'm probably misunderstanding stuff at a fundamental level, so my next question may not be worth spending any brain cycles on:
   - With the existing structure, I don't see how I'd go about picking a display viewer to use to view stuff from a specific display exporter. I can't use the keys in the attrsets, as they represent different concepts (backend vs protocol).
