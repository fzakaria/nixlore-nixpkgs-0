From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moz-idb-edit: init at unstable-2025-10-13
Date: Sat, 21 Mar 2026 06:47:09 +0000
Message-ID: <501762.rc2969233656@nixpkgs.nixlore.dev>
In-Reply-To: <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
References: <501762@nixpkgs.nixlore.dev> <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762#discussion_r2969233656
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moz-idb-edit/package.nix b/pkgs/by-name/mo/moz-idb-edit/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://gitlab.com/ntninja/moz-idb-edit.git";
> +    rev = "e008c289609138b6c575357b9889c0aa0ed14f07";
> +    hash = "sha256-4Ddfv+MZ146mQo7zOPwcmf/gUTEB4usJWjHf6y2KZ5E=";
> +  };
> +
> +  build-system = [ setuptools ];

as said above, here `with` would be better
```suggestion
  build-system = with python3Packages; [ setuptools ];
```
