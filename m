From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Wed, 25 Mar 2026 13:37:46 +0000
Message-ID: <501897.rc2988297142@nixpkgs.nixlore.dev>
In-Reply-To: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2988297142
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    twomemo
> +    typing-extensions
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    changelog = "https://github.com/Syndace/${finalAttrs.pname}/releases/tag/v${finalAttrs.version}/CHANGELOG.md";

If you want to be exact, this information should be fetched from `src`. Referencing `pname` will just break this attribute if that's changed.

```suggestion
    changelog = "https://github.com/Syndace/slixmpp-omemo/releases/tag/v${finalAttrs.version}/CHANGELOG.md";
```
