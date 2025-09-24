From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 11:15:32 +0000
Message-ID: <445755.rc2375423414@nixpkgs.nixlore.dev>
In-Reply-To: <445755.r3262363674@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev> <445755.r3262363674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#discussion_r2375423414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuna/default.nix b/pkgs/development/python-modules/tuna/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    url = "https://cdn.jsdelivr.net/npm/d3@7/dist/d3.min.js";
> +    sha256 = "sha256-8glLv2FBs1lyLE/kVOtsSw8OQswQzHr5IfwVj864ZTk=";
> +  };
> +
> +  preBuild = ''
> +    mkdir -p tuna/web/static/
> +    cp ${bootstrap-css} tuna/web/static/bootstrap.min.css
> +    cp ${d3-js} tuna/web/static/d3.min.js

```suggestion
    ln -s ${bootstrap-css} tuna/web/static/bootstrap.min.css
    ln -s ${d3-js} tuna/web/static/d3.min.js
```
