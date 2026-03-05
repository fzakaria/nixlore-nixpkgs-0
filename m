From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 08:38:06 +0000
Message-ID: <496253.rc2888518980@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.cef3d0e22f8d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.cef3d0e22f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2888518980
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
> @@ -5,44 +5,57 @@
> [...]
> +      installShellFiles
> +      makeWrapper
> +    ];
> +
> +    env = {
> +      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
> +      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
> +      HELIX_DEFAULT_RUNTIME = "${runtimeDir}";

```suggestion
      HELIX_DEFAULT_RUNTIME = runtimeDir;
```
The backquote here was useless.
