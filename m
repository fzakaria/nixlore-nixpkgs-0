From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gemini-cli-bin: 0.6.0 -> 0.6.1
Date: Sun, 28 Sep 2025 04:29:38 +0000
Message-ID: <446606.rc2384478519@nixpkgs.nixlore.dev>
In-Reply-To: <446606.rc2384395596@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev> <446606.rc2384395596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606#discussion_r2384478519
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -36,11 +33,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstallCheck
> +
> +    [[ "$("$out/bin/gemini" mcp list)" == 'No MCP'* ]]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script {

One reason I replaced it with `nix-update-script` is that it can run in pure mode. 
You can run it like this:

```bash
nix-shell --pure maintainers/scripts/update.nix --argstr package gemini-cli-bin
```

The old bash script needs impure mode:

```bash
nix-shell maintainers/scripts/update.nix --argstr package gemini-cli-bin
```

Using `nix-update-script` appears to be the common way now.

https://github.com/NixOS/nixpkgs/blob/434d0086f7f88384bc4bad8bc8b2b4f2c2e88f4f/pkgs/README.md?plain=1#L914-L924C44

However, as far as I know, there is no strong rule about which script to use.

https://github.com/NixOS/nixpkgs/issues/295028

So, I will respect what the package maintainer prefers.
