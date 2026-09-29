From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 19:11:28 +0000
Message-ID: <568020.rc4137320567@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.9b23bda887f0@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.9b23bda887f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137320567
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    EOF
> +  '';
> +
> +  meta = {
> +    inherit (macaulay2.meta) maintainers platforms;
> +    description = "Syntax highlighting and key mappings to send code to a running Macaulay2 session.";
> +    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
> +    license = lib.licenses.publicDomain;

I was a little bit confused why the main package and Vim plugin had different licenses, so I would add a clarification comment

```suggestion
    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
    # https://github.com/Macaulay2/M2/blob/1a37f6fe95badb1e5f99707a485503d213fd9d49/M2/Macaulay2/editors/vim/ftplugin/m2.vim#L3
    license = lib.licenses.publicDomain;
```
