From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Mon, 15 Dec 2025 13:24:22 +0000
Message-ID: <470593.rc2619426938@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2619426938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/gopass-summon-provider \
> +      --prefix PATH : "${lib.makeBinPath [ gopass ]}" \

Do you know if `gopass` here is used as a library or as an executable?
