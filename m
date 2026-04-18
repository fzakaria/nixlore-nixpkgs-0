From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre-next-2: init at 2.3.3
Date: Sat, 18 Apr 2026 22:27:21 +0000
Message-ID: <501287.rc3105932047@nixpkgs.nixlore.dev>
In-Reply-To: <501287.patch.a84e20293ac9@nixpkgs.nixlore.dev>
References: <501287@nixpkgs.nixlore.dev> <501287.patch.a84e20293ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501287#discussion_r3105932047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next-2/package.nix b/pkgs/by-name/og/ogre-next-2/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +      hash = "sha256-MgqoU9cw0vJcgI7hLuqlVRFdmOTwmQ93FBTgzDl69hg=";
> +    })
> +    # Fix RGB channel swap in STBICodec RGB→RGBA conversion: stb returns
> +    # RGB but the code wrote r,g,b (actually B,G,R) into PFG_RGBA8_UNORM.
> +    # master (v3-0) already has the correct write order; this backports it.
> +    # https://github.com/OGRECave/ogre-next/pull/567
> +    (fetchpatch2 {
> +      url = "https://github.com/OGRECave/ogre-next/pull/567.diff";

Please vendor all unmerged PRs to avouid hash mismatches in the future.
