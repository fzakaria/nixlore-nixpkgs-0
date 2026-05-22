From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-url-parse: modernize and migrate to pyproject
Date: Fri, 22 May 2026 21:55:02 +0000
Message-ID: <522867.rc3291383503@nixpkgs.nixlore.dev>
In-Reply-To: <522867.patch.d00c6e09404a@nixpkgs.nixlore.dev>
References: <522867@nixpkgs.nixlore.dev> <522867.patch.d00c6e09404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522867#discussion_r3291383503
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-url-parse/default.nix b/pkgs/development/python-modules/git-url-parse/default.nix
> @@ -4,39 +4,49 @@
> [...]
> -    maintainers = [ ];
> -  };
> -}
> +buildPythonPackage (
> +  finalAttrs:
> +  let
> +    inherit (finalAttrs) version;
> +  in

I dont really understand this choice over using `finalAttrs.version` directly
