From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: run shellcheck as a passthru test
Date: Tue, 03 Nov 2026 19:33:41 +0000
Message-ID: <582676.rc4459524998@nixpkgs.nixlore.dev>
In-Reply-To: <582676.rc4459402118@nixpkgs.nixlore.dev>
References: <582676@nixpkgs.nixlore.dev> <582676.rc4459402118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582676#discussion_r4459524998
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -26,10 +27,13 @@ stdenvNoCC.mkDerivation {
> [...]
>    '';
>  
> -  doCheck = buildPackages.shellcheck-minimal.compiler.bootstrapAvailable;
> -  checkPhase = ''
> -    shellcheck nixos-firewall-tool
> -  '';
> +  passthru.tests = {
> +    shellcheck = runCommand "nixos-firewall-tool-shellcheck" { } ''

Kept `runCommand` with `buildPackages.shellcheck-minimal`, since a bash script gains little from a target-side check.
