From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Mon, 25 Aug 2025 15:55:05 +0000
Message-ID: <430126.rc2298485449@nixpkgs.nixlore.dev>
In-Reply-To: <430126.rc2282685707@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.rc2282685707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2298485449
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    tag = "release/v${version}";
> +    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
> +  };
> +
> +  doCheck = true;

added:
```
  postPatch = ''
    substituteInPlace ./tty_test.py --replace 'f"{stream.name:8s} "' 'f"{stream.name:.8} "'
  '';
```

but it still fails. I think maybe we just disable tests? (i tried setting up another box to test if the current stuff passes.. but ran into about 392879 other issues getting the env setup)
