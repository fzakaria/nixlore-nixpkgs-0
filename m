From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitst: init at 0.1.16
Date: Wed, 30 Sep 2026 16:12:24 +0000
Message-ID: <568187.rc4146759395@nixpkgs.nixlore.dev>
In-Reply-To: <568187.rc4133920948@nixpkgs.nixlore.dev>
References: <568187@nixpkgs.nixlore.dev> <568187.rc4133920948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568187#discussion_r4146759395
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitst/package.nix b/pkgs/by-name/gi/gitst/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    git
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/gitst \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}

Did not know about `pkgs.gitMinimal`. That is a good question. Without having any statistics to back it up I think consumers of this type of Nix package would already have `pkgs.git` installed.
I would like to have it wrapped as the tool depends on the `git` binary explicitly.
