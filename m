From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 15:46:17 +0000
Message-ID: <588955.rc4721325596@nixpkgs.nixlore.dev>
In-Reply-To: <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev> <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#discussion_r4721325596
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commlink_6/package.nix b/pkgs/by-name/co/commlink_6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    "--set"
> +    "JDK_JAVA_OPTIONS"
> +    "-Dlog4j2.disableJmx=true"
> +    "--add-flags"
> +    "-J-XX:-UseContainerSupport"
> +    "--add-flags"
> +    "-J--add-opens=java.base/java.lang=ALL-UNNAMED"
> +  ];

I think these arguments should just be given in the `makeWrapper` command in the install phase, where they can be much more clearly formatted.

I'd also expect some commentary about why each of the arguments is necessary. `LD_LIBRARY_PATH` is fairly straightforward, but, for example, I wouldn't expect `XDG_DATA_DIRS` to normally be necessary, so it'd be good to explain why it is needed here.
