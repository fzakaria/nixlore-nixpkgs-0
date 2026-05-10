From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 12:36:53 +0000
Message-ID: <517802.rc3214853705@nixpkgs.nixlore.dev>
In-Reply-To: <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3214853705
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -184,12 +185,18 @@ rec {
>      :::
>    */
>    mkEnableOption =
> +    let

Not sure if i like the inlining for a performance win of what exactly? Can you measure how much we save here?
dry maintainable code vs inlining for performance reasons is a tradeoff in nix unfortunately.
