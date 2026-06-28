From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.viztracer: init at 1.1.1
Date: Sun, 28 Jun 2026 23:42:52 +0000
Message-ID: <536140.rc3488724078@nixpkgs.nixlore.dev>
In-Reply-To: <536140.patch.4a5269510ee4@nixpkgs.nixlore.dev>
References: <536140@nixpkgs.nixlore.dev> <536140.patch.4a5269510ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536140#discussion_r3488724078
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/viztracer/default.nix b/pkgs/development/python-modules/viztracer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "viztracer" ];
> +
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +    export HOME="$PWD/.home"
> +    mkdir -p "$HOME"

this looks like a suspiciously good candidate for `writableTmpDirAsHomeHook` ;)
