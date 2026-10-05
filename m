From: "fqidz" <fqidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Mon, 05 Oct 2026 13:56:46 +0000
Message-ID: <568903.rc4184788097@nixpkgs.nixlore.dev>
In-Reply-To: <568903.rc4175214819@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.rc4175214819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4184788097
X-GitHub-Login: fqidz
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

👍 fixed and tested. It seems the only video player backends for 5.2.0 are vlc and mpv.
