From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Sat, 04 Oct 2025 16:01:10 +0000
Message-ID: <437073.c3368377658@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3368377658
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone wanting to test this, you can use the config below to test geoblock:
```
  services.traefik = {
    plugins = with pkgs; [ fosrl-badger geoblock ];
    # extra config needed for geoblock
    staticConfigOptions.entryPoints.websecure.http.middlewares = "my-GeoBlock";
    dynamicConfigOptions = {
      http.middlewares.my-GeoBlock.plugin.geoblock = {
        silentStartUp = false;
        allowLocalRequests = true;
        logLocalRequests = false;
        logAllowedRequests = false;
        logApiRequests = false;
        api = "https://get.geojs.io/v1/ip/country/{ip}";
        apiTimeoutMs = 500;
        cacheSize = 25;
        forceMonthlyUpdate = true;
        allowUnknownCountries = false;
        unknownCountryApiResponse = "nil";
        countries = [ "NL" ];
      };
    };
  };
```
remember to add your country to the countries list ;)
