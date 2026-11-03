From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Tue, 03 Nov 2026 18:13:47 +0000
Message-ID: <572618.rc4458689232@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.f6d2fa767426@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.f6d2fa767426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4458689232
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --add-flags "$out/lib/node_modules/@y/hub/bin/init-db.js" \
> +      --set NODE_PATH "$out/lib/node_modules"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Collaborative note taking, wiki and documentation platform that scales. Built with Django and React. Opensource alternative to Notion or Outline";

From [pkgs/README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/b556c98e02812aa5a67fa37a2be8e25904c37a56/pkgs/README.md#meta-attributes), particularly

> * `meta.description` must:
>   * Be short, just one sentence.

```suggestion
    description = "Collaborative note taking, wiki and documentation platform";
```

`meta.longDescription` is a thing though, if you insist:

```suggestion
    description = "Collaborative note taking, wiki and documentation platform";
    longDescription = ''
      A collaborative note taking, wiki and documentation platform that scales.
      Built with Django and React. Opensource alternative to Notion or Outline.
    '';
```
