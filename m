From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Sun, 02 Nov 2025 05:35:49 +0000
Message-ID: <446714.rc2484229956@nixpkgs.nixlore.dev>
In-Reply-To: <446714.rc2483894021@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev> <446714.rc2483894021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#discussion_r2484229956
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acli/package.nix b/pkgs/by-name/ac/acli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-v";
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    sources = {

```
    platforms = lib.attrNames finalAttrs.passthru.sources;
```
```
        for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
          update-source-version "acli" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
        done
```

Since we need these for generating `meta.platforms` and `updateScript`, sources should be accessible in `finalAttrs`. This avoids polluting the env and makes it easier for people to override them. Therefore, I believe placing `sources` in `finalAttrs` is reasonable.
