From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Fri, 26 Dec 2025 18:38:47 +0000
Message-ID: <473565.rc2648545350@nixpkgs.nixlore.dev>
In-Reply-To: <473565.rc2648440331@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.rc2648440331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2648545350
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
> @@ -28,6 +29,14 @@ buildHomeAssistantComponent rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "fix-tests-pr-394.patch";
> +      url = "https://github.com/signalkraft/mypyllant-component/pull/394.patch";
> +      hash = "sha256-V/0oBCuPjU6oVvtq+Zcw+lUnrtcgwbEFqM9NK7wPgsQ=";
> +    })

We only need the [‎tests/test_services.py‎](https://github.com/signalkraft/mypyllant-component/pull/394/changes#diff-caee650c3003842e9277d696a063ab724d42606e64cbf44cf1deb9d1d67d1d98) hunks. We don't care about pyproject/uv version pins.
