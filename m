From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen-studio: init at 0.3.0
Date: Tue, 15 Jul 2025 23:10:00 +0000
Message-ID: <425609.rc2208872402@nixpkgs.nixlore.dev>
In-Reply-To: <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
References: <425609@nixpkgs.nixlore.dev> <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425609#discussion_r2208872402
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/${pname}" \
> +      --set LD_LIBRARY_PATH "${LD_LIBRARY_PATH}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^${pname}-v([0-9.]+)$" ];

```suggestion
    extraArgs = [ "--version-regex=^lutgen-studio-v([0-9.]+)$" ];
```
