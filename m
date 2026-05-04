From: "handdara" <handdara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.arxiv
Date: Mon, 04 May 2026 01:46:40 +0000
Message-ID: <516190.c4367745334@nixpkgs.nixlore.dev>
In-Reply-To: <516190@nixpkgs.nixlore.dev>
References: <516190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516190#issuecomment-4367745334
X-GitHub-Login: handdara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had this issue, here was my workaround for the moment in flakes where I'm using papis.
```nix
{
  inputs = {
    # ...
    papis.url = "github:papis/papis";
  };
  outputs = { self }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      # ...
      {
        # ...
        packages = [
          # ...
          # pkgs.papis <-- used to be thisv
          inputs.papis.packages.${system}.papis
        ];
      });
}
```
