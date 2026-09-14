From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activemq-cpp: init at 3.9.5
Date: Mon, 14 Sep 2026 10:03:55 +0000
Message-ID: <561940.rc4004090930@nixpkgs.nixlore.dev>
In-Reply-To: <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
References: <561940@nixpkgs.nixlore.dev> <561940.patch.e06fdc5854c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561940#discussion_r4004090930
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq-cpp/package.nix b/pkgs/by-name/ac/activemq-cpp/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "activemq-cpp";
> +  version = "3.9.5";
> +
> +  src = fetchurl {
> +    url = "mirror://apache/activemq/activemq-cpp/${finalAttrs.version}/activemq-cpp-library-${finalAttrs.version}-src.tar.gz";
> +    hash = "sha256-WFgQbyG7VB1aOUeQZzGiGHsA3JGHD6TgKGagPpi+opI=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "apache";
    repo = "activemq-cpp";
    tag = "activemq-cpp-${finalAttrs.version}";
    hash = "sha256-cgy5aAhJcvhnIjEte4EpcX6oNyIHFKzepKzc97mbtg0=";
  };
  
  sourceRoot = "${finalAttrs.src.name}/activemq-cpp";
```

Maybe we could build this package directly from the upstream Git repository.
