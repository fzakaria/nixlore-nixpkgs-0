From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Thu, 31 Jul 2025 13:36:42 +0000
Message-ID: <429227.c3140010438@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3140010438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if php8.5 would break anything 😅 


I've also configured to reduce the php footprint

```
phpfpm.pools = lib.mkIf config.services.privatebin.enable {
  privatebin.phpPackage = lib.mkForce (pkgs.php.withExtensions ({ enabled, all }: with all; [
    filter
    zlib
  ]));
};
```
