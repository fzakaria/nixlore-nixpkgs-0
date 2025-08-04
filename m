From: "janfrode" <janfrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static-web-server: no way to order advanced options
Date: Mon, 04 Aug 2025 08:10:33 +0000
Message-ID: <429893.c3149572562@nixpkgs.nixlore.dev>
In-Reply-To: <429893@nixpkgs.nixlore.dev>
References: <429893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429893#issuecomment-3149572562
X-GitHub-Login: janfrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I skipped this packaged service config, and do my own, editing the toml-file directly. Including an option for doing this in the package would be nice..

```
# cat services/static-web-server.nix
{ pkgs, lib, ... }:{

  environment.systemPackages = [ pkgs.static-web-server ];
  systemd.packages = [ pkgs.static-web-server ];
  systemd.sockets.static-web-server = {
    wantedBy = [ "sockets.target" ];
    # Start with empty string to reset upstream option
    listenStreams = [ "" "80"  ];
  };
  systemd.services.static-web-server = {
     enable = true;
     wantedBy = [ "multi-user.target" ];
     serviceConfig = {
        # Remove upstream sample environment file; use config.toml exclusively
        EnvironmentFile = [ "" ];
        ExecStart = [ "" "${pkgs.static-web-server}/bin/static-web-server --fd 0 --config-file /etc/static-web-server.toml --root /srv/www" ];
        # Supplementary groups doesn't work unless we create the group ourselves
        SupplementaryGroups = [ "" ];
        BindReadOnlyPaths = "/srv/www";
      };
  };

environment.etc."static-web-server.toml" = {
        text = ''
    [advanced]

    [[advanced.headers]]
    headers = { Access-Control-Allow-Origin = "*" }
    source = "/.well-known/openpgpkey/*"

    [general]
    directory-listing = false
        '';
        mode = "0444";
};
}
```
