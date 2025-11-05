From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Wed, 05 Nov 2025 22:35:32 +0000
Message-ID: <458947.rc2496413639@nixpkgs.nixlore.dev>
In-Reply-To: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev> <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#discussion_r2496413639
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      http-nu is a tool that allows you to serve Nushell closures over HTTP,
> +      making it easy to create web services using Nushell's powerful scripting
> +      capabilities.
> +    '';
> +    homepage = "https://github.com/cablehead/http-nu";
> +    changelog = "https://github.com/cablehead/http-nu/blob/v${version}/changes/v${version}.md";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

```suggestion
    maintainers = with lib.maintainers; [ cboecking  ];
```
Since you care about this package it makes sense to become its maintainer, not sure it makes sense to init an orphan package.

You can include another commit adding your name to the [maintainers list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), and then a third commit adding yourself as maintainer of this package.

You can squash the formatting commit and have 3 commits with titles like this:
- http-nu: init at 0.5.0
- maintainers: add cboecking
- http-nu: add maintainer cboecking
