From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.2.1
Date: Sun, 27 Sep 2026 20:46:58 +0000
Message-ID: <564679.rc4116892330@nixpkgs.nixlore.dev>
In-Reply-To: <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
References: <564679@nixpkgs.nixlore.dev> <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564679#discussion_r4116892330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "maniacx";
> +    repo = "BudsLink";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ifXtA90qmO9cAo02j4pDGEP5NbUvonBwmX1Yv3MnF/E=";
> +  };
> +

```suggestion

   postPatch = ''
    substituteInPlace meson.build \
      --replace-fail "get_option('libdir'),  APP_ID)" "get_option('libdir'))"
  '';

```

otherwise it gets installed into the wrong directory
