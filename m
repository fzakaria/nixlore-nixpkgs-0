From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Mon, 30 Mar 2026 11:09:11 +0000
Message-ID: <501959.c4154166524@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4154166524
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the one hand I'm a bit wary it may break people's more complicated configs

I wouldn't say my config is actually complicated:
```
  services.bind = {
    enable = true;
    listenOn = [ "192.168.20.1" "192.168.24.1" ];
    forwarders = [ "8.8.8.8" "1.1.1.1" "8.8.4.4" "1.0.0.1" ];
    cacheNetworks = [ "192.168.20.0/24" "192.168.24.0/24" ];
    zones = {
      "nibylandia.lan" = {
        master = true;
        file = "/var/lib/bind/nibylandia.lan.zone";
        extraConfig = ''
          allow-update { key "bind-key-2021-12-27"; };
        '';
      };
      "20.168.192.in-addr.arpa" = {
        master = true;
        file = "/var/lib/bind/20.168.192.in-addr.arpa.zone";
        extraConfig = ''
          allow-update { key "bind-key-2021-12-27"; };
        '';
      };
      "24.168.192.in-addr.arpa" = {
        master = true;
        file = "/var/lib/bind/24.168.192.in-addr.arpa.zone";
        extraConfig = ''
          allow-update { key "bind-key-2021-12-27"; };
        '';
      };
    };
    extraConfig = ''
      key "bind-key-2021-12-27" {
        algorithm hmac-sha512;
        include "${config.age.secrets.ddnsKeyBind.path}";
      };
    '';
    extraOptions = ''
      dnssec-validation no;
    '';
  };
```

And the error message I'm getting with this change merged is… not very helpful:
```
scylla# PAGER= nix log /nix/store/803cglvnwhay2mnpwvlfxr9d04hcjg3w-named.conf.drv
Checking named configuration file...
/nix/store/ncmzpfc7pn6p3nv5q0djp2viprvxxsnl-named.conf:24: parsing failed: file not found
```
