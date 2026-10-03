From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sat, 03 Oct 2026 22:41:18 +0000
Message-ID: <568903.rc4175214819@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4175214819
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    })
> +  ];
> +
> +  patchPhase = ''
> +    # fix video player because the lib directory paths they use to find mpv are hard-coded
> +    substituteInPlace src/ui/Logic/VideoPlayers/LibMpvDynamic/LibMpvDynamicPlayer.cs \
> +      --replace-fail '"/usr/local/lib",' '"${mpv}/lib",'
> +  '';

we might need to do a similar patch in `src/ui/Logic/VideoPlayers/LibVlcDynamic/LibVlcDynamicPlayer.cs` and the other backends
