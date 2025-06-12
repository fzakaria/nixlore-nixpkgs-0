From: "jolheiser" <jolheiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mazanoke: init at 1.1.5
Date: Thu, 12 Jun 2025 03:32:44 +0000
Message-ID: <416021.rc2141608138@nixpkgs.nixlore.dev>
In-Reply-To: <416021.rc2141566036@nixpkgs.nixlore.dev>
References: <416021@nixpkgs.nixlore.dev> <416021.rc2141566036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416021#discussion_r2141608138
X-GitHub-Login: jolheiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mazanoke/package.nix b/pkgs/by-name/ma/mazanoke/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-B/AF4diMNxN94BzpZP/C+K8kNj9q+4SDKWa/qd4LrVU=";
> +  };
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p $out/share/mazanoke
> +    cp ./index.html ./favicon.ico ./manifest.json ./service-worker.js $out/share/mazanoke
> +    cp -r ./assets $out/share/mazanoke/assets

I'd be open to adding a module as well, though I'm unsure what the preference would be for serving the files.
Anything from nginx to darkhttpd would work.
