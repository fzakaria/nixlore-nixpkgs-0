From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 07 Sep 2026 12:45:01 +0000
Message-ID: <556079.rc3949844594@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3949844594
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodebb/package.nix b/pkgs/by-name/no/nodebb/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    # has no root package.json (upstream keeps it under install/).
> +    postFetch = ''
> +      cp $out/install/package.json $out/package.json
> +    '';
> +  };
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json

I think we should plead with upstream to maintain the lock file.

Relevant 

https://github.com/NodeBB/NodeBB/blob/e89e89a726bdf9baf52c97d821b225414d50bcbd/install/docker/entrypoint.sh#L68
https://github.com/NodeBB/NodeBB/commit/9a3b684228f3bd2f7439c6e4265f712f79167147

I think they support installation via yarn, pnpm, npm from the docker entrypoint script. I am not sure what to do about the other lock files. Maybe do what texlyre does, https://github.com/TeXlyre/texlyre/discussions/308 but that might be too much to ask of upstream.
