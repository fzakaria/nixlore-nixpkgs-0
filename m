From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 13:25:30 +0000
Message-ID: <432725.rc4816957534@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4816957534
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  '';
> +
> +  versionCheckProgramArg = "--help";
> +  versionCheckKeepEnvironment = "GZ_CONFIG_PATH";
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=gz-tools${lib.versions.major finalAttrs.version}_([\\d\\.]+)" ];

Slightly more readable with:


```suggestion
      extraArgs = [
        "--version-regex"
        "gz-tools${lib.versions.major finalAttrs.version}_([\\d\\.]+)"
      ];
```
