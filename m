From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Fri, 22 May 2026 23:19:29 +0000
Message-ID: <501812.rc3291597804@nixpkgs.nixlore.dev>
In-Reply-To: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r3291597804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    else if with stdenvNoCC.hostPlatform; (isLinux && isx86_64) then
> +      {
> +        url = "https://downloads.getcritiq.dev/releases/v${finalAttrs.version}/Critiq.deb";
> +        hash = "sha256-wmJN3RDngcimy//365z0iCd0K8TSYzM3VHAanCwvtmg=";
> +      }
> +    else
> +      throw "Unsupported platform"
> +  );

Please use an attrset to select the correct url and hash instead of this if else chain.
I think we want to use pkgs.system here and then attrNames to generate meta.platforms.
