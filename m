From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cockpit: cockpit: unauthenticated remote code execution due to ssh command-line argument injection
Date: Wed, 08 Apr 2026 21:28:05 +0000
Message-ID: <507922.c4209786068@nixpkgs.nixlore.dev>
In-Reply-To: <507922@nixpkgs.nixlore.dev>
References: <507922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507922#issuecomment-4209786068
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can explicitly disable remote login by default, to mitigate it? i.e.
```nix
{ lib, ... }:

{
  services.cockpit.settings.WebService.LoginTo = lib.mkDefault false;
}
```
and maybe add a warning about the CVE if the package version is < 360 and LoginTo is unset or enabled
