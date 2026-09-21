From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-aio-pika: init at 0.64b0
Date: Mon, 21 Sep 2026 20:34:32 +0000
Message-ID: <558061.rc4066188902@nixpkgs.nixlore.dev>
In-Reply-To: <558061.patch.e1c6e1ec4cff@nixpkgs.nixlore.dev>
References: <558061@nixpkgs.nixlore.dev> <558061.patch.e1c6e1ec4cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558061#discussion_r4066188902
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # Upstream hasn't released a version supporting aio-pika>=10 yet; a fix is
> +  # open upstream (verified working against 10.0.1 by its author) but not
> +  # yet merged: https://github.com/open-telemetry/opentelemetry-python-contrib/pull/4998
> +  postPatch = ''
> +    substituteInPlace src/opentelemetry/instrumentation/aio_pika/package.py \
> +      --replace-fail "aio_pika >= 7.2.0, < 10.0.0" "aio_pika >= 7.2.0, < 11.0.0"
> +  '';

or
```suggestion
  pythonRelaxDeps = [ "aio_pika" ];
```
