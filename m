From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 15:35:26 +0000
Message-ID: <531392.rc3408178065@nixpkgs.nixlore.dev>
In-Reply-To: <531392.patch.ca256ddcb8ff@nixpkgs.nixlore.dev>
References: <531392@nixpkgs.nixlore.dev> <531392.patch.ca256ddcb8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392#discussion_r3408178065
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocoa-archive/package.nix b/pkgs/by-name/co/cocoa-archive/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-gDEMQQJn/bgHpviI38BjYqu/r0SRwh9K1m4cC0pQusM=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +
> +    tests = {
> +      simple = runCommand "${finalAttrs.pname}-test" { } ''

Optional: Maybe [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) could work as a more generic and effective test? (E.g. testing both that it runs and that the proper version is reported.)
