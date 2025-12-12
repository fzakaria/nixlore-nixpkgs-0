From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: fix missing ui png
Date: Fri, 12 Dec 2025 17:59:29 +0000
Message-ID: <470202.rc2615117111@nixpkgs.nixlore.dev>
In-Reply-To: <470202.patch.88aecc4e0c5a@nixpkgs.nixlore.dev>
References: <470202@nixpkgs.nixlore.dev> <470202.patch.88aecc4e0c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470202#discussion_r2615117111
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -115,7 +115,7 @@ python3.pkgs.buildPythonApplication {
>    '';
>  
>    postInstall = ''
> -    ln -s ${tribler-webui} $out/lib/python*/site-packages/tribler/ui
> +    ln -s ${tribler-webui} $out/lib/python3.12/site-packages/tribler/ui

```suggestion
    ln -s ${tribler-webui} $out/${python312.sitePackages}/tribler/ui
```
