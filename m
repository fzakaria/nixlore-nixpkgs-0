From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: fix exploit in create_invite_route function
Date: Sun, 21 Dec 2025 16:54:18 +0000
Message-ID: <472955.rc2637955939@nixpkgs.nixlore.dev>
In-Reply-To: <472955.patch.e1d49c752acb@nixpkgs.nixlore.dev>
References: <472955@nixpkgs.nixlore.dev> <472955.patch.e1d49c752acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472955#discussion_r2637955939
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -87,6 +87,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-UHlKAYgIkVtZJV+H2Xl7HssV03Q3XNxluMfLRY2e+Do=";
>    };
>  
> +  # this patch is probably unneeded with the next release
> +  patches = [ ./continuwuity-exploit-fix.diff ];

```suggestion
  patches = [
    # Fixes a zero-day security vulnerability
    # https://fedi.transgender.ing/notes/agj9mne73ias00d8
    # Cherry-pick of commits b2bead67ac8bc45de9a612578f295e5b7fc6c2b5 and 7fa4fa98628593c1a963f5aa8dbc3657d604b047
    # but with conflicts resolved for 0.5.0-rc.8.1
    ./continuwuity-exploit-fix.diff
  ];
```
