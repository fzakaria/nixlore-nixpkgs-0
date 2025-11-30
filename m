From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 22:23:43 +0000
Message-ID: <458884.rc2575021990@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2575021990
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,569 @@
> [...]
> +              options = {
> +                "hashkey" = ''
> +                  Secret value used to generate the checksums of sessions.
> +                  This should be a random string of 32 or 64 bytes.
> +                '';
> +                "blockkey" = ''
> +                  Key for encrypting data in the sessions. Must be either 16, 24, or 32 bytes.
> +                '';

It's okay to include the command used to generate the secret https://search.nixos.org/options?channel=unstable&query=openssl+rand

```suggestion
                  This should be a random string of 32 or 64 bytes.
                  Generate one using `openssl rand -hex 32`
                '';
                "blockkey" = ''
                  Key for encrypting data in the sessions. Must be either 16, 24, or 32 bytes.
                  Generate one using `openssl rand -hex 16
                '';
```

`-hex 64` and `-hex 32`
Hit the warning and error  `hub.go:214: WARNING: The sessions hash key should be 32 or 64 bytes but is 128 bytes`

https://github.com/strukturag/nextcloud-spreed-signaling/blob/139b24d11b030def95d7b8583c0caecc77ebe52a/hub.go#L225
