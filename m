From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noxdir: init at 0.9.0
Date: Thu, 25 Sep 2025 05:33:02 +0000
Message-ID: <445937.rc2377781803@nixpkgs.nixlore.dev>
In-Reply-To: <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev> <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937#discussion_r2377781803
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noxdir/package.nix b/pkgs/by-name/no/noxdir/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-fy/ETTGJKgVubf5s+Lgc0rW7q571mMjVh7V7/VBrRD4=";
> +  };
> +
> +  vendorHash = "sha256-NtrTLF6J+4n+bnVsfs+WAmlYeL0ElJzwaiK1sk59z9k=";
> +
> +  checkPhase = "go test -v -buildvcs -race ./...";

phases must remain adjustable
```suggestion
  checkPhase = ''
    runHook preCheck
    go test -v -buildvcs -race ./...
    runHook postCheck
  '';
```
