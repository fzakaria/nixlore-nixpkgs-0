From: "janstenpickle" <janstenpickle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: dhcp4-server not compiled with mysql support
Date: Thu, 04 Dec 2025 18:12:52 +0000
Message-ID: <466833.c3613668512@nixpkgs.nixlore.dev>
In-Reply-To: <466833@nixpkgs.nixlore.dev>
References: <466833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466833#issuecomment-3613668512
X-GitHub-Login: janstenpickle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mweinelt.

For anyone else encountering this issue here is the exact fix:

```nix
services.kea.dhcp4.settings.hooks-libraries = [
  { library = "${pkgs.kea}/lib/kea/hooks/libdhcp_mysql.so"; }
];
```
