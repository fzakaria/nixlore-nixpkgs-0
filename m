From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Fri, 02 Jan 2026 21:14:45 +0000
Message-ID: <472650.rc2658408945@nixpkgs.nixlore.dev>
In-Reply-To: <472650.patch.2fc2e374cdc3@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.patch.2fc2e374cdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2658408945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
> @@ -161,10 +148,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postInstall = ''
> -    wrapProgram "$out/bin/suricatasc" \
> -      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")
>      substituteInPlace "$out/etc/suricata/suricata.yaml" \
> -      --replace "/etc/suricata" "$out/etc/suricata"
> +      --replace-fail "/etc/suricata" "$out/etc/suricata"

```suggestion
      --replace-fail "/etc/suricata" "${placeholder "out"}/etc/suricata"
```
