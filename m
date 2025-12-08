From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Mon, 08 Dec 2025 12:09:08 +0000
Message-ID: <458884.rc2598379986@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2575021990@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2575021990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2598379986
X-GitHub-Login: Naxdy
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

That's because afaict it looks at each character as a single byte (UTF-8? ASCII?). So doing `openssl rand -hex 64` will actually yield a 128 byte key from the server's perspective, since it prints two characters per byte (from `00` to `ff`).

For reference, my hashkey consists of 32 alphanumeric characters (upper and lowercase), generated with KeePassXC's password generator.

I think the reason they say "bytes" instead of "characters" is because perhaps unicode is treated differently? I haven't tried it though.
