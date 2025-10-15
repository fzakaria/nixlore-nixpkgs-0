From: "p-revo" <p-revo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.incus: PATH for truenas_incus_ctl not defined
Date: Wed, 15 Oct 2025 06:40:10 +0000
Message-ID: <451914.c3404795491@nixpkgs.nixlore.dev>
In-Reply-To: <451914@nixpkgs.nixlore.dev>
References: <451914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451914#issuecomment-3404795491
X-GitHub-Login: p-revo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback.

I looked into the nix package repo and put together a build script for the truenas_incus_ctl program, which worked OK for me. However, I am quite new to Nix and not sure about the procedures to add a new package. 

Hopefully someone can pick this up an merge it into the pkg repo.

```
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "truenas_incus_ctl";
  version = "0.7.4";

  src = fetchFromGitHub {
    owner = "truenas";
    repo = "truenas_incus_ctl";
    rev = "v${version}";
    hash = "sha256-2AlLyU46I4gy7X4sdk/635Ru+8bcbELG1nvQKhDsQD8=";
  };

  vendorHash = "sha256-4mm28T6nWTe3UvwGJ1S7s09ZSRZjm6TGcTD13vazUa4=";

  subPackages = [ "." ];

  meta = with lib; {
    description = "Tool to administer datasets, snapshots and network shares on a TrueNAS server";
    homepage = "https://github.com/truenas/truenas_incus_ctl/";
    changelog = "https://github.com/truenas/truenas_incus_ctl/releases/";
    license = licenses.asl20;
#    maintainers = with maintainers; [ TODO ];
    mainProgram = "truenas_incus_ctl";
  };
}
```
