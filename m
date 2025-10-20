From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Mon, 20 Oct 2025 12:23:53 +0000
Message-ID: <453075.rc2444859941@nixpkgs.nixlore.dev>
In-Reply-To: <453075.rc2441529819@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.rc2441529819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2444859941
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

as promised, here is a pr cleaning up `with lib` in other prometheus exporters (unrelated to merging this PR): https://github.com/NixOS/nixpkgs/pull/453188
