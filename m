From: "jasonboukheir" <jasonboukheir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: litellm: missing prisma client
Date: Sat, 11 Oct 2025 19:09:00 +0000
Message-ID: <432925.c3393598371@nixpkgs.nixlore.dev>
In-Reply-To: <432925@nixpkgs.nixlore.dev>
References: <432925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432925#issuecomment-3393598371
X-GitHub-Login: jasonboukheir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same error, so tried to fix it following the instructions from https://github.com/BerriAI/litellm/issues/10024. However, I had trouble setting up prism. So...

I was able to get it working by using podman and the docker container. Here is my nix module:
```nix
{...}: {
  virtualisation.oci-containers.containers = {
    litellm = {
      autoStart = true;
      image = "berriai/litellm:main-stable";
      cmd = [
        "--port=3200"
        "--host=localhost"
      ];
      environment = {
        "DATABASE_URL" = "postgresql://litellm@localhost:5432/litellm";
      };
      environmentFiles = [
        "/var/lib/secrets/liteLlmSecrets"
      ];
      extraOptions = [
        "--network=host"
      ];
    };
  };
  services.postgresql = {
    ensureUsers = [
      {
        name = "litellm";
        ensureDBOwnership = true;
      }
    ];
    ensureDatabases = [
      "litellm"
    ];
  };
}
```
---

My First Attempt
I was hoping to do something like this to my nix config, not sure it would setup the right environment though:
```nix
{
  pkgs,
  lib,
  ...
}: {
  services.litellm = {
    enable = true;
    port = 3200;
    environment = {
      "DATABASE_URL" = "postgresql://litellm@localhost:5432/litellm";
    };
    environmentFile = "/var/lib/secrets/liteLlmSecrets";
  };
  systemd.services.litellm = {
    serviceConfig = {
      ExecStartPre = "${lib.getExe pkgs.python3Packages.prisma} generate --schema ${pkgs.litellm}/lib/python3.13/site-packages/litellm/proxy/schema.prisma";
    };
  };
}
```
And I started testing it by setting up a shell to see if that command would work. But there are a lot of dependencies that are missing, and I just gave up:
```sh
> nix shell nixpkgs#python3Packages.litellm nixpkgs#openssl nixpkgs#python3Packages.prisma nixpkgs#nodejs
> prisma generate --schema ./result/lib/python3.13/site-packages/litellm/proxy/schema.prisma
Installing Prisma CLI
Warning Precompiled engine files are not available for nixos, please provide the paths via environment variables, see https://pris.ly/d/custom-engines
> Downloading Prisma engines for linux-nixos [                    ] 0%Error: Failed to fetch sha256 checksum at https://binaries.prisma.sh/all_commits/393aa359c9ad4a4bb28630fb5613f9c281cde053/linux-nixos/schema-engine.sha256 - 404 Not Found

If you need to ignore this error (e.g. in an offline environment), set the PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING environment variable to a truthy value.
Example: PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING=1
```
For now I'm going to just run the containers using podman and wire them up manually to my psql instance (looking at compose2nix).
