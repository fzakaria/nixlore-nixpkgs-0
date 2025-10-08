From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Wed, 08 Oct 2025 15:19:09 +0000
Message-ID: <432446.rc2414229571@nixpkgs.nixlore.dev>
In-Reply-To: <432446.patch.abf2fec82680@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev> <432446.patch.abf2fec82680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#discussion_r2414229571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/level-zero/setup-hook.sh b/pkgs/by-name/le/level-zero/setup-hook.sh
> @@ -0,0 +1,7 @@
> +if [ -d /run/opengl-driver/lib ]; then
> +  export LD_LIBRARY_PATH="/run/opengl-driver/lib:$LD_LIBRARY_PATH"
> +fi
> +
> +if [ -d /run/opengl-driver-32/lib ]; then
> +  export LD_LIBRARY_PATH="/run/opengl-driver-32/lib:$LD_LIBRARY_PATH"

```suggestion
  export LD_LIBRARY_PATH="/run/opengl-driver/lib${LD_LIBRARY_PATH:+:}${LD_LIBRARY_PATH:-}""
fi

if [ -d /run/opengl-driver-32/lib ]; then
  export LD_LIBRARY_PATH="/run/opengl-driver-32/lib${LD_LIBRARY_PATH:+:}${LD_LIBRARY_PATH:-}""
```
this way we make sure to never add an empty `:` at the end
