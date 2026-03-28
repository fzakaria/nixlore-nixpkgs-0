From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-sans: remove __MACOSX folder causing conflicts
Date: Sat, 28 Mar 2026 15:02:27 +0000
Message-ID: <501413.rc3004925305@nixpkgs.nixlore.dev>
In-Reply-To: <501413.rc3004769269@nixpkgs.nixlore.dev>
References: <501413@nixpkgs.nixlore.dev> <501413.rc3004769269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501413#discussion_r3004925305
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-sans/package.nix b/pkgs/by-name/fi/fira-sans/package.nix
> @@ -21,6 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> +  postInstall = ''
> +    rm -r "__MACOSX"

That seems worse to me, I'd rather that it *does* fail in that case so I'm notified to clean up the derivation, rather than silently allowing dead code to sit around in the possible future
