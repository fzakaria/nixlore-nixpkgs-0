From: "hieutran21198" <hieutran21198@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Mon, 13 Oct 2025 16:26:58 +0000
Message-ID: <450617.c3398206470@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3398206470
X-GitHub-Login: hieutran21198
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use old version declared here: https://lazamar.co.uk/nix-versions/?package=awscli2&version=2.15.32&fullName=awscli2-2.15.32&keyName=awscli2&revision=07518c851b0f12351d7709274bbbd4ecc1f089c7&channel=nixpkgs-unstable

```nix
{
  config,
  namespace,
  lib,
  pkgs,
  ...
}: let
  awscliSrc =
    import (builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/e6f23dc08d3624daab7094b701aa3954923c6bbb.tar.gz";
      sha256 = "sha256-3a7Tha/RwYlzH/v3PJrG7+HjOj4c6YOv2K8sqdGsHVQ=";
    }) {
      system = "x86_64-linux";
    };
in {
  config = {
    home.packages =
      (with pkgs; [
        aws-vault
        // ...
      ])
      ++ [awscliSrc.awscli2];
  };
}
```
