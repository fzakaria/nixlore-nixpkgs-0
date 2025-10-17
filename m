From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Fri, 17 Oct 2025 10:25:03 +0000
Message-ID: <452876.rc2439213919@nixpkgs.nixlore.dev>
In-Reply-To: <452876.patch.66595d469ee9@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev> <452876.patch.66595d469ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876#discussion_r2439213919
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/dupes/default.nix b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0-unstable-2025-10-16";
> +  src = fetchFromGitHub {
> +    owner = "mshnwq";
> +    repo = "dupes.yazi";
> +    rev = "4666b6f299c2257c011f622319ae97fab8adbabe";
> +    hash = "sha256-v9xuSY/i/trIHHbOPbijd0AmcUb2vufNL9BSjBE6+Vo=";
> +  };
> +

to make the plugin self-contained, let's patch Jdupes here: https://github.com/Mshnwq/dupes.yazi/blob/main/main.lua#L413
```suggestion
  postPatch = ''
    substituteInPlace main.lua --replace-fail \
      'set_state("cmdline", "jdupes")' \
      'set_state("cmdline", "${lib.getExe jdupes}")'
  '';
```
