From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.ente: Creating public sharing links
Date: Sat, 25 Jul 2026 01:25:08 +0000
Message-ID: <545451.c5076060564@nixpkgs.nixlore.dev>
In-Reply-To: <545451@nixpkgs.nixlore.dev>
References: <545451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545451#issuecomment-5076060564
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: 
I think I was right. 
I made it work with this workaround : 
```nix
      let
        mainDomain = "pics.mydomain.com";

        ente-web-albums = pkgs.ente-web.override {
          enteApp = "albums";
          enteMainUrl = "https://${mainDomain}";
          extraBuildEnv = {
            NEXT_PUBLIC_ENTE_ENDPOINT = "https://api.${mainDomain}";
            NEXT_PUBLIC_ENTE_ALBUMS_ENDPOINT = "https://albums.${mainDomain}";
            NEXT_TELEMETRY_DISABLED = "1";
          };
        };
      in
        services.nginx.virtualHosts = {
          "albums.${mainDomain}" = {
            forceSSL = true;
            enableACME = true;

            locations."/" = {
              root = ente-web-albums;
              tryFiles = "$uri $uri.html /index.html";
              extraConfig = ''
                add_header Access-Control-Allow-Origin 'https://api.${mainDomain}';
              '';
            };
          };
        };
        services = {
          ente = {
            web = {
              enable = true;
              domains = {
                albums = "albums.${mainDomain}";
              };
            };
        };
}
```
