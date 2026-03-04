From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 15:16:35 +0000
Message-ID: <496253.rc2884378835@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884378835
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      installShellFiles
> +      mdbook
> +    ];
> +
> +    env = {
> +      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
> +      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
> +      HELIX_DEFAULT_RUNTIME = "${runtimeDir}";

```suggestion
      HELIX_DEFAULT_RUNTIME = "${finalAttrs.src}/runtime";
```


Dropping your `runtimeDir` definition and using this should be equivalent.
Moreover in `runtime/` there is a `queries` directory you probably want to drop.

Even if actually using `runtimeDir = runCommand ...` (i.e. copying the runtime files in a separate store path) makes sense if your goal is to keep the closure as small as possible, otherwise doing as I suggest above would put the entire helix's source in the helix's runtime closure. We are talking about ~7MB so it's up to you if you want to simplify the code and lose 7MB, I don't have strong opinions.
