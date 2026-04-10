From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 10 Apr 2026 18:35:00 +0000
Message-ID: <507728.rc3066099387@nixpkgs.nixlore.dev>
In-Reply-To: <507728.rc3065992270@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.rc3065992270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3066099387
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -85,6 +87,84 @@ let
> [...]
> +          | while IFS= read -r line; do
> +              case "$line" in
> +                '''|*[!0-9]*)
> +                  printf '%s\n' "$line" >&2
> +                  ;;
> +                *)
> +                  if [ "$line" != "$last" ]; then
> +                    printf '  bootstrap progress: %s%%\n' "$line" >&2

Oh wow, I didn't know about zenity, it seems actually so nice, thanks a lot!
