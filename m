From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonzo: 0.3.0 -> 0.4.2
Date: Wed, 03 Jun 2026 17:34:14 +0000
Message-ID: <523567.rc3350621191@nixpkgs.nixlore.dev>
In-Reply-To: <523567.patch.513b18602ee0@nixpkgs.nixlore.dev>
References: <523567@nixpkgs.nixlore.dev> <523567.patch.513b18602ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523567#discussion_r3350621191
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
> @@ -1,34 +1,68 @@
> [...]
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  preBuild = ''
> +    # Ensure web/dist exists for go:embed
> +    mkdir -p web/dist
> +    cp -r ${webui}/share/dist/* web/dist
> +  '';

this change makes the webui derivation overrideable

```suggestion
    cp -r $webui/share/dist/* web/dist
  '';
  inherit webui;
```
