From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runs-on-cli: init at 3.6.2
Date: Fri, 20 Nov 2026 16:18:13 +0000
Message-ID: <587508.rc4644834798@nixpkgs.nixlore.dev>
In-Reply-To: <587508.patch.d25b2237ddce@nixpkgs.nixlore.dev>
References: <587508@nixpkgs.nixlore.dev> <587508.patch.d25b2237ddce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587508#discussion_r4644834798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  postPatch = ''
> +    # Upstream bumps Go at a faster cadence than nixpkgs
> +    substituteInPlace go.mod --replace-fail "go 1.27.4" "go 1.27.3"
> +  '';

Please use sed to just relax this to the major.minor version.
