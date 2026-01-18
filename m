From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Sun, 18 Jan 2026 02:37:10 +0000
Message-ID: <480915.rc2702008782@nixpkgs.nixlore.dev>
In-Reply-To: <480915.rc2701973308@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev> <480915.rc2701973308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#discussion_r2702008782
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
> @@ -27,7 +27,7 @@ steam-run "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable
>  # Extract the glue version.
>  glueversion=$(grep -Po '(?<=get_cs_glue_version\(\) \{ return )[0-9]+(?=; \})' "$gluedir"/mono_glue.gen.cpp)
> 
> -patchdir=./patches/gen_cs_glue_version.py/
> +patchdir="$(dirname -- "$0")/patches/gen_cs_glue_version.py/"

I think this script is just meant to be run from the containing directory.  Unfortunately it's failing for me for other reasons on NixOS:

```
/nix/store/scpzimb81f5bazrfn4cg9az0jc60spak-steam-run: line 7: /tmp/nix-shell-171004-2293959882/tmp.YErYuPeaoY/Godot_v3.6.2-stable_mono_x11_64/Godot_v3.6.2-stable_mono_x11.64: No such file or directory
```

I don't think `steam-run` is able to run it any more.

Could you revert just this one line?
