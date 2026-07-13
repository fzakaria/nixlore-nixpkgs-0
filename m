From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 13 Jul 2026 08:53:37 +0000
Message-ID: <490985.c4956156408@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4956156408
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may use a [lib.types.attrTag](https://nixos.org/manual/nixos/unstable/#sec-option-types-sums) instead of a `mode` enum to define a mutually exclusive set of options. This would look like:
```nix
routing = lib.mkOption {
  description = "How management server routing data is provided (choose exactly one).";
  type = types.attrTag {
    generated = mkOption {
      type = types.submodule { options.settings = mkOption { /* … */ }; };
      description = "Generate a single config file from settings.";
    };
    directory = mkOption {
      type = types.path;
      description = "Use generated files from this directory.";
    };
    external = mkOption {
      type = types.path;
      description = "Use an externally-managed config file at this path.";
    };
  };
};
```
And it would be consumed as:
```nix
config = lib.mkMerge [
  (lib.mkIf (cfg.routing ? generated) { /* … cfg.routing.generated.settings … */ })
  (lib.mkIf (cfg.routing ? directory) { /* … cfg.routing.directory … */ })
  (lib.mkIf (cfg.routing ? external)  { /* … cfg.routing.external … */ })
];
```
It's already used in other places:
[services.firewalld.zones.<name>.sources](https://search.nixos.org/options?channel=26.05&from=50&query=firewalld#show=option%253Aservices.firewalld.zones.%253Cname%253E.sources)
[services.misskey.reverseProxy.webserver](https://search.nixos.org/options?channel=26.05&query=misskey+reverseProxy#show=option%253Aservices.misskey.reverseProxy.webserver)
