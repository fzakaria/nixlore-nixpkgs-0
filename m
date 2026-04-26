From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Update yarn-berry to 4.14
Date: Sun, 26 Apr 2026 15:45:12 +0000
Message-ID: <513716.c4322396535@nixpkgs.nixlore.dev>
In-Reply-To: <513716@nixpkgs.nixlore.dev>
References: <513716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513716#issuecomment-4322396535
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build pgadmin4 at https://github.com/pgadmin-org/pgadmin4/commit/79e490c5fa6031af7baa83f04f751bdc790dc408 with Yarn 4.14.1 from https://github.com/NixOS/nixpkgs/pull/512685/changes/4ed16aacb358b22ec9e21cec2b48ef5a90fe800a by only updating the `yarnHash`:
```sh
nix-build --option sandbox relaxed -E '
  let
    pkgs = import (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/4ed16aacb358b22ec9e21cec2b48ef5a90fe800a.tar.gz";
      sha256 = "1hhnjjxshm3lypad3pni0q1bq6fwn9skx8y0ah62qqd6qs0spiqp";
    }) {};
    
    pgAdminYarnHash = "sha256-OPuIm8GvMICpRpo7U3kvgV/64uilTkXP34IBqfZJiFo=";
    pgAdmin4Src = pkgs.fetchFromGitHub {
      owner = "pgadmin-org";
      repo = "pgadmin4";
      rev = "79e490c5fa6031af7baa83f04f751bdc790dc408";
      hash = "sha256-aF1r98QMLLoSCScXFgPIKBX3nUM6Ooh4QddkU5bHQ/M=";
    };
  in
    pkgs.pgadmin4.overrideAttrs (old: {
      src = pgAdmin4Src;
      offlineCache = pkgs.yarn-berry_4.fetchYarnBerryDeps {
        missingHashes = old.missingHashes;
        src = pgAdmin4Src + "/web";
        hash = pgAdminYarnHash;
      };
    })
  '
```
https://github.com/user-attachments/assets/42ff8355-782c-45c3-9b65-3e63c2006e27
