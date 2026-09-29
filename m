From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitst: init at 0.1.16
Date: Tue, 29 Sep 2026 13:19:41 +0000
Message-ID: <568187.rc4133920948@nixpkgs.nixlore.dev>
In-Reply-To: <568187.patch.5ed8ee0371c5@nixpkgs.nixlore.dev>
References: <568187@nixpkgs.nixlore.dev> <568187.patch.5ed8ee0371c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568187#discussion_r4133920948
X-GitHub-Login: Curious-r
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

gitst seems to only need the core git commands. Would you consider switching the runtime dependency to gitMinimal? That would reduce the default closure. However, if users typically already have full git installed, using gitMinimal could result in two git packages being present in `/nix/store`. Curious to hear your thoughts.
