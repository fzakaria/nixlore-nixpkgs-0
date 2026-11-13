From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-tiles: init at 2.4.2
Date: Fri, 13 Nov 2026 17:31:56 +0000
Message-ID: <537816.rc4566551402@nixpkgs.nixlore.dev>
In-Reply-To: <537816.patch.6e2c477e61cb@nixpkgs.nixlore.dev>
References: <537816@nixpkgs.nixlore.dev> <537816.patch.6e2c477e61cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537816#discussion_r4566551402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rekor-tiles/package.nix b/pkgs/by-name/re/rekor-tiles/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "(v2) Signature Transparency Log designed for ease of use, low cost, and minimal maintenance.";
> +    homepage = "https://github.com/sigstore/rekor-tiles";
> +    changelog = "https://github.com/sigstore/rekor-tiles/releases/tag/v${finalAttrs.version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ andrewzah ];

```suggestion
  meta = {
    description = "(v2) Signature Transparency Log designed for ease of use, low cost, and minimal maintenance.";
    homepage = "https://github.com/sigstore/rekor-tiles";
    changelog = "https://github.com/sigstore/rekor-tiles/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ andrewzah ];
```
