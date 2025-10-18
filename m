From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Sat, 18 Oct 2025 09:58:16 +0000
Message-ID: <453075.rc2441975495@nixpkgs.nixlore.dev>
In-Reply-To: <453075.rc2441529819@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.rc2441529819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2441975495
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +
> +  passthru.tests = {
> +    inherit (nixosTests.prometheus-exporters) tailscale;
> +  };
> +
> +  meta = with lib; {

fixed :+1: I had bootstrapped this exporter using another from the latest checkout, so it seems like some other exporters need a cleanup too. I'll make a PR doing so.
