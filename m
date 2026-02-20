From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: init at 0.1.32
Date: Fri, 20 Feb 2026 00:05:14 +0000
Message-ID: <481033.rc2830731056@nixpkgs.nixlore.dev>
In-Reply-To: <481033.rc2724766628@nixpkgs.nixlore.dev>
References: <481033@nixpkgs.nixlore.dev> <481033.rc2724766628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481033#discussion_r2830731056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-X=main.gitCommit=${finalAttrs.src.rev}"
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    bubblewrap
> +    socat
> +    bpftrace
> +  ];

> Did I mix up the goal of `buildInputs`, that's what I understood it was for?

buildInputs is for libraries used at compile time. You are most likely searching for the snippet I post in the 2nd comment.
