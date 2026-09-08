From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Tue, 08 Sep 2026 17:21:33 +0000
Message-ID: <554085.c5589110066@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5589110066
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discovered by @thkukuk. this is an issue with NixOS's NSS handling. Usually NixOS programs can utilize the NSCD socket, but because shadow is sensitive, nscd doesn't answer it. `pwaccessd.service` then tries to load `systemd_nss.so` and fails, so the call to `getspent` fails for systemd-homed users.

The solution I came up with is:

```nix
systemd.services.pwaccessd.serviceConfig.Environment = [
  "LD_LIBRARY_PATH=${lib.makeLibraryPath [ pkgs.systemd ]}"
];
```
