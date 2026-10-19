From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziggity: init at 0.62.0
Date: Mon, 19 Oct 2026 20:16:53 +0000
Message-ID: <570288.rc4318410090@nixpkgs.nixlore.dev>
In-Reply-To: <570288.patch.9a90fa72a298@nixpkgs.nixlore.dev>
References: <570288@nixpkgs.nixlore.dev> <570288.patch.9a90fa72a298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570288#discussion_r4318410090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    export HOME=$TMPDIR
> +    git config --global user.name nixbld
> +    git config --global user.email nixbld@localhost
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ziggity \
> +      --suffix PATH : ${lib.makeBinPath [ git ]}

```suggestion
      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
```
