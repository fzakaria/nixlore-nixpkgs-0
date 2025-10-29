From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Wed, 29 Oct 2025 18:05:23 +0000
Message-ID: <453987.c3462925213@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987#issuecomment-3462925213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yzhou216 did you not see my earlier comment? I showed you a working derivation. https://github.com/karpfediem/mgmt/blob/feature/nix/package.nix
> 
> EDIT: I've now opened my own PR where i also add myself to this package's maintainer list #456777
> 
> ```nix
> {
>   augeas,
>   buildGoModule,
>   fetchFromGitHub,
>   gotools,
>   lib,
>   libvirt,
>   libxml2,
>   nex,
>   pkg-config,
>   ragel,
> }:
> buildGoModule rec {
>   pname = "mgmt";
>   version = "1.0.0";
> 
>   src = ./.;
> 
>   postPatch = ''
>     patchShebangs misc/header.sh
>   '';
>   preBuild = ''
>     make lang resources funcgen
>   '';
> 
>   buildInputs = [
>     augeas
>     libvirt
>     libxml2
>   ];
> 
>   nativeBuildInputs = [
>     gotools
>     nex
>     pkg-config
>     ragel
>   ];
> 
>   ldflags = [
>     "-s"
>     "-w"
>     "-X main.program=${pname}"
>     "-X main.version=${version}"
>   ];
> 
>   subPackages = [ "." ];
> 
>   vendorHash = "sha256-XZTDqN5nQqze41Y/jOhT3mFHXeR2oPjXpz7CJuPOi8k=";
> 
>   meta = with lib; {
>     description = "Next generation distributed, event-driven, parallel config management";
>     homepage = "https://mgmtconfig.com";
>     license = licenses.gpl3Only;
>     maintainers = with maintainers; [ urandom ];
>     mainProgram = "mgmt";
>   };
> }
> ```

Sorry, I missed the previous comment.  The PR LGTM, so I'm closing this.  Thank you!
