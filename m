From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:45:41 +0000
Message-ID: <458502.rc2592941056@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516120460@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516120460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592941056
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +pkgs.runCommandWith
> +  {
> +    name = "test-escapePythonBytes";
> +    derivationArgs = {
> +      inherit allBytesExceptNullPath emptyFilePath textFilePath;
> +      nativeBuildInputs = [ pythonTestScript ];
> +    };
> +  }

I prefer using `pkgs.runCommandWith` over `pkgs.runCommand` because I think that `pkgs.runCommandWith` calls are slightly easier to read and understand. In my opinion, the fact that you have to write `name = "whatever";` in a `pkgs.runCommandWith` call makes it slightly easier for people to understand that `"whatever"` is a name. Also, I think that people in general have a slightly easier time understanding functions like `{ foo, bar, baz }: null` than functions like `foo: bar: baz: null`. That first form just seems more familiar and intuitive to me.

That being said, those are all tiny advantages that are unlikely to turn into any real benefit here because it’s unlikely that someone who isn’t already skilled with the Nix language would read this code anyway. I mainly used `pkgs.runCommandWith` because that’s what I always use. Are there any advantages to using `pkgs.runCommand` over `pkgs.runCommandWith` in this situation?
