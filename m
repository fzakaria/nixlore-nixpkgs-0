From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 09:04:06 +0000
Message-ID: <453904.rc2609755913@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2609111072@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2609111072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609755913
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +        defaultName = "denoDeps-fetched-${finalAttrs.pname}-${finalAttrs.version}";
> +      in
> +      {
> +        name =
> +          if enableAutoFodInvalidation then
> +            fodNameGenerator argsForFodInvalidation finalAttrs.pname finalAttrs.version
> +          else
> +            args.name or defaultName;

I'm quite aware.

But when you look at the end of the file you will see that I am not exposing this interface directly to the user, but am wrapping it. And in the wrapper, there are default values for pname and version
