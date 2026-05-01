From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Fri, 01 May 2026 21:14:41 +0000
Message-ID: <511525.rc3175250476@nixpkgs.nixlore.dev>
In-Reply-To: <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev> <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525#discussion_r3175250476
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-network-simulator/package.nix b/pkgs/by-name/sh/shadow-network-simulator/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/shadow \
> +      --prefix PATH : ${lib.makeBinPath [ util-linux ]}
> +  '';
> +
> +  doCheck = false;

Just noting it down, no action needed: it's rather unfortunate that the tests don't seem to be working. I've tried to fiddle with it a bit and can't seem to get them to work >.>
