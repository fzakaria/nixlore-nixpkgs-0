From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Wed, 13 Aug 2025 07:36:19 +0000
Message-ID: <433072.c3182543615@nixpkgs.nixlore.dev>
In-Reply-To: <433072@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#issuecomment-3182543615
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are users supposed to pass in doInstallCheck? Is it by using pkgs.callPackage along with modulePath to find the location of this file? If so, am I wrong to think it's a lesser known pattern than overrideAttrs?

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ca/caddy/package.nix#L81

`withPlugins` is a passthru function (more details in https://github.com/NixOS/nixpkgs/pull/358586), so you'd use it like this:

```nix
pkgs.caddy.withPlugins {
  plugins = [
    "github.com/WeidiDeng/caddy-cloudflare-ip@v0.0.0-20231130002422-f53b62aa13cb"
    "github.com/caddy-dns/cloudflare@v0.2.2-0.20250724223520-f589a18c0f5d"
    "github.com/caddyserver/cache-handler@v0.16.0"
    "github.com/darkweak/storages/badger/caddy@v0.0.15"
    "github.com/ueffel/caddy-brotli@v1.6.0"
    "github.com/darkweak/souin=github.com/darkweak/souin@v1.7.8-0.20250812092955-b2a08bf1141e"
  ];
  hash = "sha256-9tNj477aHLvlS8PdG0bmDKPqmH/x1PEkog3w4LWW1Jk=";
  doInstallCheck = false;
}
```
