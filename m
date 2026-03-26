From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sklearn2pmml: init at 0.129.2
Date: Thu, 26 Mar 2026 16:16:33 +0000
Message-ID: <494361.rc2996130647@nixpkgs.nixlore.dev>
In-Reply-To: <494361.patch.f2d3ed45dc3e@nixpkgs.nixlore.dev>
References: <494361@nixpkgs.nixlore.dev> <494361.patch.f2d3ed45dc3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494361#discussion_r2996130647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sklearn2pmml/default.nix b/pkgs/development/python-modules/sklearn2pmml/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    repo = "sklearn2pmml";
> +    tag = version;
> +    hash = "sha256-iyCbDtJ/Tg26JJzivD9dQ5x9ev2ShAIc3lbu2KuV0IE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace sklearn2pmml/__init__.py \
> +      --replace-fail 'result.extend(["java"])' 'result.extend(["${lib.getExe jre}"])'

Would be cool to use a minimal jre. You can discover the modules that are required with jdeps.
