From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Sat, 10 Jan 2026 10:37:33 +0000
Message-ID: <478676.rc2678540457@nixpkgs.nixlore.dev>
In-Reply-To: <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev> <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#discussion_r2678540457
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -34,7 +39,14 @@ buildNpmPackage (finalAttrs: {
> [...]
> -      --unset DEV
> +      --unset DEV \
> +      --unset DEV \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          socat
> +          bubblewrap
> +        ]

```js
  if (((R3 = A), !SVB())) {
    let G = RR(),
      Z = "Sandbox dependencies are not available on this system.";
    if (G === "linux")
      Z += " Required: ripgrep (rg), bubblewrap (bwrap), and socat.";
    else if (G === "macos") Z += " Required: ripgrep (rg).";
    else Z += ` Platform '${G}' is not supported.`;
    throw Error(Z);
  }
```

So we should only add it in linux
