From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 07:29:24 +0000
Message-ID: <558711.rc4023529083@nixpkgs.nixlore.dev>
In-Reply-To: <558711.rc4023015252@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.rc4023015252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4023529083
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    cp -r resources $out/share/sub2api/
> +
> +    wrapProgram $out/bin/sub2api \
> +      --set-default PRICING_FALLBACK_FILE \
> +        "$out/share/sub2api/resources/model-pricing/model_prices_and_context_window.json"
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

Good call. I dropped the hand-written `update.sh` (and the separate `hashes.json`) in favor of `nix-update-script`:

```nix
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--subpackage"
    "frontend"
  ];
};
```

with the version and hashes inlined in `package.nix` so nix-update can rewrite them. I've also bumped the package to 0.2.5 with `nix-update sub2api --subpackage frontend`, which updated the source hash, `vendorHash` and the frontend `pnpmDeps` hash automatically.
