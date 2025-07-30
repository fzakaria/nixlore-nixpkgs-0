From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rego-query: init at 0.0.14
Date: Wed, 30 Jul 2025 04:18:49 +0000
Message-ID: <429497.rc2241491297@nixpkgs.nixlore.dev>
In-Reply-To: <429497.patch.5b96e5ccd424@nixpkgs.nixlore.dev>
References: <429497@nixpkgs.nixlore.dev> <429497.patch.5b96e5ccd424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429497#discussion_r2241491297
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rego-query/package.nix b/pkgs/by-name/re/rego-query/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postCheck = ''
> +    # Place the binary in the usual build location so that the tests will work.
> +    mkdir -p build
> +    ln -s $GOPATH/bin/rq build
> +
> +    sh ./smoketest/smoketest.sh
> +  '';

```suggestion
  postCheck = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    substituteInPlace smoketest/smoketest.sh \
      --replace-fail 'RQ="$(pwd)/../build/rq"' "RQ=$GOPATH/bin/rq"
    patchShebangs --build smoketest/smoketest.sh
    smoketest/smoketest.sh
  '';
```
