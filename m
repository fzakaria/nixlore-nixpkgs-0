From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 01:32:58 +0000
Message-ID: <481484.c3766035414@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3766035414
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered an issue when trying to update my config to use this new version. In my old config I had this:
```nix
  services.resolved = {
    enable = true;
    extraConfig =
      let
        host = lib.strings.toCamelCase hostname;
        next-dns-id = secrets."next-dns-id";
      in
      ''
        [Resolve]
        DNS=45.90.28.0#${host}-${next-dns-id}.dns.nextdns.io
        DNS=45.90.30.0#${host}-${next-dns-id}.dns.nextdns.io
        DNS=2a07:a8c0::#${host}-${next-dns-id}.dns.nextdns.io
        DNS=2a07:a8c1::#${host}-${next-dns-id}.dns.nextdns.io

        # Enable DNS for msu.edu to access MSU sites on MSU WiFi
        Domains=~msu.edu
        DNS=35.8.0.7
        DNS=35.8.0.8
        DNS=35.8.0.9

        DNSOverTLS=yes
        Cache=yes
      '';
  };
```

This allowed me to use the provided DNS's (35...) only for msu.edu sites since in certain circumstances my NextDNS config prevented connections.

However when trying to migrate to this new version, I am getting this "DNS is duplicated" since I am trying to specify DNSs for a specific domain. Is there any way to do that with the new version @delliottxyz?

```nix
services.resolved = {
  enable = true;
  settings.Resolve =
    let
      host = lib.strings.toCamelCase hostname;
      next-dns-id = secrets."next-dns-id";
    in
    {
      DNS = [
        "45.90.28.0#${host}-${next-dns-id}.dns.nextdns.io"
        "45.90.30.0#${host}-${next-dns-id}.dns.nextdns.io"
        "2a07:a8c0::#${host}-${next-dns-id}.dns.nextdns.io"
        "2a07:a8c1::#${host}-${next-dns-id}.dns.nextdns.io"
      ];
      Domains = "~msu.edu";
      DNS = [
        "DNS=35.8.0.7"
        "DNS=35.8.0.8"
        "DNS=35.8.0.9"
      ];
      DNSOverTLS = "yes";
      Cache = "yes";
    };
};
```
