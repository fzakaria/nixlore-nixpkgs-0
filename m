From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ebpf-exporter: 2.4.2 -> 2.5.1
Date: Thu, 02 Oct 2025 15:50:08 +0000
Message-ID: <447992.rc2399283032@nixpkgs.nixlore.dev>
In-Reply-To: <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
References: <447992@nixpkgs.nixlore.dev> <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447992#discussion_r2399283032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -1,82 +1,90 @@
> [...]
> -      license = lib.licenses.mit;
> -      maintainers = with lib.maintainers; [ jpds ];
> -      platforms = lib.platforms.linux;
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = {
> +      inherit (nixosTests.prometheus-exporters) ebpf;
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };

Use `versionCheckHook` instead.
