From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 08:42:22 +0000
Message-ID: <456989.rc2533188228@nixpkgs.nixlore.dev>
In-Reply-To: <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2533188228
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
> +              str
> +              int
> +              bool
> +              path
> +            ];
> +          options = {
> +            music_directory = lib.mkOption {
> +              type = with lib.types; either path (strMatching "(http|https|nfs|smb)://.+");

I realize this is from the existing config so feel free to ignore, but I believe valid schemas depends on what storage plugins you have activated. There is at least `udisks://` in addition to these. Maybe it would be less error prone to just ensure that it looks like a URI somehow, instead of hardcoding a list of schemas
