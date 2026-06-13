From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-uml: init at 2.0a
Date: Sat, 13 Jun 2026 13:39:24 +0000
Message-ID: <523436.rc3408031011@nixpkgs.nixlore.dev>
In-Reply-To: <523436.patch.74fecfad8818@nixpkgs.nixlore.dev>
References: <523436@nixpkgs.nixlore.dev> <523436.patch.74fecfad8818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523436#discussion_r3408031011
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tikz-uml/package.nix b/pkgs/by-name/ti/tikz-uml/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    # multiple-outputs.sh fails if $out is not defined
> +    # source: https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-custom-packages
> +    (writeShellScript "force-tex-output.sh" ''
> +      out="''${tex-}"
> +    '')
> +  ];

We have also improved this:
```suggestion
  # multiple-outputs.sh fails if $out is not defined
  preHook = ''
    out="''${tex-}"
  '';
```
