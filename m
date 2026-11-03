From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: run shellcheck as a passthru test
Date: Tue, 03 Nov 2026 19:22:44 +0000
Message-ID: <582676.rc4459414212@nixpkgs.nixlore.dev>
In-Reply-To: <582676.patch.fadbd12b8867@nixpkgs.nixlore.dev>
References: <582676@nixpkgs.nixlore.dev> <582676.patch.fadbd12b8867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582676#discussion_r4459414212
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -26,10 +27,13 @@ stdenvNoCC.mkDerivation {
> [...]
>  
> -  doCheck = buildPackages.shellcheck-minimal.compiler.bootstrapAvailable;
> -  checkPhase = ''
> -    shellcheck nixos-firewall-tool
> -  '';
> +  passthru.tests = {
> +    shellcheck = runCommand "nixos-firewall-tool-shellcheck" { } ''
> +      ${lib.getExe shellcheck-minimal} ${finalAttrs.src}/nixos-firewall-tool

```suggestion
      ${lib.getExe buildPackages.shellcheck-minimal} ${finalAttrs.src}/nixos-firewall-tool
```
if we keep `runCommand` and not do `targetPackages.runCommand`, we should do this intead.
