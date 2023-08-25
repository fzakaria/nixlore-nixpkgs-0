From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Fri, 25 Aug 2023 02:20:56 +0000
Message-ID: <30723.c1692662760@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-1692662760
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the inspiration re. `nix2container`, @nlewo! I have used this solution and adapted it to the nixpkgs standard library, for use in my flake-based system configuration. As the source you linked notes, it requires:

1. an authentication file, which has to get passed into the build sandbox. This means every nix closure you build can access all the docker images behind the credentials you set here; this is fine in my use case, but might not be in yours. As I use agenix, this is how I set that up: 
   ```nix
    age.secrets.ghcr-auth-json = {
      file = ./ghcr-auth-json.age;
      mode = "0440";
      group = "nixbld";
    };
    nix.settings.extra-sandbox-paths = [config.age.ghcr-auth-json.path];
   ```
2. A strategically-placed override that will make all calls to `skopeo` pass the authentication file in. Here's how I did that:
   ```nix
    (pkgs.dockerTools.override
      {
        skopeo = pkgs.writeScriptBin "skopeo" ''exec ${pkgs.skopeo}/bin/skopeo "$@" --authfile=${config.age.ghcr-auth-json.path}'';
      })
    .pullImage { inherit name tag; ... }
   ```

Overall, I think this should remain working for as long as nixpkgs uses skopeo for its docker tools image-pulling function. Hope it helps somebody else.
