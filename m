From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aqua: init at 2.62.2
Date: Thu, 30 Jul 2026 20:03:18 +0000
Message-ID: <546548.rc3685879985@nixpkgs.nixlore.dev>
In-Reply-To: <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev> <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548#discussion_r3685879985
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postCheck = ''
> +    go test ./... -skip='^TestUnarchiver_Unarchive$'
> +  '';

```suggestion
```
this runs tests across the whole tree, which is what pulls in the network-dependent `TestUnarchiver_Unarchive` in the first place. you're also dropping `-vet=off`, so upstream vet failures will break the build, i assume that was unintentional

by default `subPackages` keeps the check phase to `cmd/aqua`, which is probably what you want
