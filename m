From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Sun, 09 Aug 2026 18:54:01 +0000
Message-ID: <510662.rc3744873193@nixpkgs.nixlore.dev>
In-Reply-To: <510662.patch.3d6c9c2cbaeb@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.patch.3d6c9c2cbaeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3744873193
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram-go/package.nix b/pkgs/by-name/ma/mautrix-telegram-go/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-tKoqtGCkUtCT/SMxRX6LzivGu0p/AM6TPDQoW9plTyE=";
> +  };
> +
> +  vendorHash = "sha256-+VDdJg5RZzMrphJ5SK+YbdENhPiHJpwGY/JqBJewtUo=";
> +
> +  ldflags = [
> +    "-X"
> +    "main.Tag=v${finalAttrs.version}"

```suggestion
    "main.Tag=${finalAttrs.tag}"
```

Need to use tag version, otherwise an error occurs:

```
panic: invalid semver: 26.07

goroutine 1 [running]:
go.mau.fi/util/progver.semverToCalver({0x2441c71, 0x5})
	go.mau.fi/util@v0.9.11/progver/progver.go:110 +0x185
go.mau.fi/util/progver.ProgramVersion.Init({{0x221a929, 0x10}, {0x2272feb, 0x23}, {0x2201880, 0x5}, 0x1, {0x0, 0x0}, {0x2441c70, ...}, ...}, ...)
	go.mau.fi/util@v0.9.11/progver/progver.go:64 +0x18a
maunium.net/go/mautrix/bridgev2/matrix/mxmain.(*BridgeMain).InitVersion(0x393e380, {0x2441c70?, 0x0?}, {0x2205b2f?, 0x1bab690?}, {0x2205b2f?, 0x0?})
	maunium.net/go/mautrix@v0.29.0/bridgev2/matrix/mxmain/main.go:451 +0x170
main.main()
	go.mau.fi/mautrix-telegram/cmd/mautrix-telegram/main.go:94 +0xdc
```

Same on mautrix-whatsapp: https://github.com/NixOS/nixpkgs/blob/ee48b147c18c7de1e6ec97dc74792be42724bed1/pkgs/by-name/ma/mautrix-whatsapp/package.nix#L36
