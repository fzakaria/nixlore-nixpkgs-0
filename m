From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omasnap: init at 1.26.3
Date: Fri, 13 Nov 2026 19:33:19 +0000
Message-ID: <587644.rc4567734815@nixpkgs.nixlore.dev>
In-Reply-To: <587644.patch.0a20f0ba66b1@nixpkgs.nixlore.dev>
References: <587644@nixpkgs.nixlore.dev> <587644.patch.0a20f0ba66b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587644#discussion_r4567734815
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omasnap/package.nix b/pkgs/by-name/om/omasnap/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  postPatch = ''
> +    # Upstream hardcoded /usr/share/wayland-protocols; fixed upstream in https://github.com/omacom/omasnap/pull/232
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "/usr/share/wayland-protocols" \
> +        "${wayland-protocols}/share/wayland-protocols"
> +
> +    # Smoke tests invoke /bin/cat and /usr/bin/env bash directly, which do not exist in the Nix build sandbox.
> +    substituteInPlace tests/pin-interaction-smoke.cpp \

substituteInPlace accepts multiple file names as positional arguments.
