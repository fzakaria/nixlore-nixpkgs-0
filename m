From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 14:49:14 +0000
Message-ID: <503858.rc3001448842@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000647341@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000647341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001448842
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -352,7 +352,136 @@ let
> [...]
> -    genJqSecretsReplacement =
> +    genJqSecretsReplacement = genSecretsReplacement toJSON;
> +
> +    /*
> +      Takes a generator, some options, an attrset and a file path and generates a bash snippet that
> +      outputs a file created from the generator at the file path with all instances of
> +
> +      { _secret = "/path/to/secret" }

For context, I copy pasted the current docstring from `genJqSecretsReplacement` and changed a few phrasing here and there when they didn't apply anymore because of the more generic context.

Should I just replace the docstring on `genJqSecretsReplacement` with the list of arguments followed by saying it's like `genSecretsReplacement` but specialized on json?
