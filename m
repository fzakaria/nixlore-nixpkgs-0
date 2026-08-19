From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarin: init at 1.4.0
Date: Wed, 19 Aug 2026 14:45:18 +0000
Message-ID: <546108.rc3814025008@nixpkgs.nixlore.dev>
In-Reply-To: <546108.patch.f51828ee9490@nixpkgs.nixlore.dev>
References: <546108@nixpkgs.nixlore.dev> <546108.patch.f51828ee9490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546108#discussion_r3814025008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarin/package.nix b/pkgs/by-name/sa/sarin/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  # GoVersion is read from the build toolchain so it never drifts. The value
> +  # contains spaces, so it is single-quoted: `go build` splits -ldflags
> +  # shell-style and honours the quotes, keeping it as one -X value.
> +  preBuild = ''
> +    ldflags+=("-X 'go.aykhans.me/sarin/internal/version.GoVersion=$(go version)'")
> +  '';

```suggestion
  ldflags = [ "-X 'go.aykhans.me/sarin/internal/version.GoVersion=${go.version}'" ];
```
