From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/throne: allow resolve1.flush-caches action
Date: Fri, 20 Nov 2026 10:01:26 +0000
Message-ID: <590781.c7036668415@nixpkgs.nixlore.dev>
In-Reply-To: <590781@nixpkgs.nixlore.dev>
References: <590781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590781#issuecomment-7036668415
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8Vinso8 could you confirm that it is working?

You can use the following snippet override the module being used to the one from this PR:

```nix
  disabledModules = [ "programs/throne.nix" ];
  imports =
    let
      nixpkgs' = fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/a38bd5bc24bc9b00d76f05abd46c70bbf166d0dd.tar.gz";
        sha256 = "sha256-+XNXBvszyb3YPZLq9XIAf4QslfLLEJWATYFdQfV3kFE=";
      };
    in
    [ "${nixpkgs'}/nixos/modules/programs/throne.nix" ];
```

If you want to you could use flakes to pin my branch as a flake input an use that in place of `nixpkgs'`
