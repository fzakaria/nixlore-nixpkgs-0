From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tu: init at 0.4.0
Date: Tue, 29 Jul 2025 21:38:21 +0000
Message-ID: <429457.rc2241070928@nixpkgs.nixlore.dev>
In-Reply-To: <429457.patch.e48861432974@nixpkgs.nixlore.dev>
References: <429457@nixpkgs.nixlore.dev> <429457.patch.e48861432974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429457#discussion_r2241070928
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tu/package.nix b/pkgs/by-name/tu/tu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-tZilaezZfpIrN/aU/hN1i7lgeI98U/H9rgEny8PthY0=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool to convert a natural language date/time string to UTC";
> +    homepage = "https://github.com/ad-si/tu";
> +    changelog = "https://github.com/ad-si/tu/blob/${finalAttrs.src.tag}/changelog.md";

```suggestion
    changelog = "https://github.com/ad-si/tu/blob/v${finalAttrs.version}/changelog.md";
```

Do reference `src`, as it may not be available if it is overridden.
