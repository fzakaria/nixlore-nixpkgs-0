From: "treyfortmuller" <treyfortmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Mon, 17 Nov 2025 20:35:00 +0000
Message-ID: <440951.c3543731306@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3543731306
X-GitHub-Login: treyfortmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also using the appimage one, however i encountered that the appimage demands en_GB locale to be set and i was unable to change it by setting any of the locale envvars in profile. the following snippet worked for me (after logout/login)
>
> ```
>   i18n.defaultLocale = lib.mkForce "en_GB.UTF-8";
> 
> i18n.supportedLocales = [
>   "en_GB.UTF-8/UTF-8"
>   "en_US.UTF-8/UTF-8"
> ];
> ```
Whats the symptom without those locality settings? These are NixOS options on your host and not added to the derivation or something right?

Things seem to be working fine for me here:
```
nix-repl> nixosConfigurations.<my host>.config.i18n.defaultLocale
"en_US.UTF-8"

nix-repl> nixosConfigurations.<my host>.config.i18n.supportedLocales
[
  "C.UTF-8/UTF-8"
  "en_US.UTF-8/UTF-8"
]
```
