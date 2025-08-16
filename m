From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pocket-id: fails to connect to local postgres database using Unix socket
Date: Sat, 16 Aug 2025 21:07:04 +0000
Message-ID: <434306.c3193908602@nixpkgs.nixlore.dev>
In-Reply-To: <434306@nixpkgs.nixlore.dev>
References: <434306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434306#issuecomment-3193908602
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting it, I had to modify your reproducer so it fails with the postgres connection error instead of others:

```nix
      { config, pkgs, ... }:
      let
        username = "pocketid"; # The default has a - in it, which isn't a valid unquoted postgres db name
      in
      {
        users = {
          groups."${username}" = { };
          users."${username}" = {
            isSystemUser = true;
            group = "${username}";
          };
        };

        services.pocket-id = {
          enable = true;
          user = "${username}";
          group = "${username}";
          settings = {
            TRUST_PROXY = true;
            DB_PROVIDER = "postgres";
            DB_CONNECTION_STRING = "host=/run/postgres user=${username} database=${username}";
            KEYS_STORAGE = "database";
            # don't do this in production!
            ENCRYPTION_KEY_FILE = toString (with pkgs; stdenvNoCC.mkDerivation {
              name = "pocket-id-encryption-key";
              buildInputs = [ openssl ];
              phases = [ "installPhase" ];
              installPhase = ''
                openssl rand -base64 32 > $out
              '';
            });
          };
        };

        services.postgresql = {
          enable = true;
          ensureUsers = [
            {
              name = "${config.services.pocket-id.user}";
              ensureDBOwnership = true;
            }
          ];
          ensureDatabases = [ username ];
        };
      };
```

Edit: I just realized you already made a PR, I'll check it soon :)
