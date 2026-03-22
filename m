From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Mar 2026 02:02:39 +0000
Message-ID: <502031.rc2970669120@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2970669120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -61,8 +64,7 @@ buildPythonPackage {
>      homepage = "https://github.com/robusta-dev/prometrix";
>      license = lib.licenses.mit;
>      maintainers = [ ];
> -    # prometheus-api-client 0.5.5 is not working
> -    # https://github.com/robusta-dev/prometrix/issues/14
> -    broken = lib.versionAtLeast prometheus-api-client.version "0.5.3";
> +    # Uses pydantic v1 APIs which break on Python 3.14
> +    broken = pythonAtLeast "3.14";

Use `disabled`.
