From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Apparmor: Allow locking config dir
Date: Tue, 10 Nov 2026 20:16:08 +0000
Message-ID: <582256.rc4530005475@nixpkgs.nixlore.dev>
In-Reply-To: <582256.patch.ae8a239d5401@nixpkgs.nixlore.dev>
References: <582256@nixpkgs.nixlore.dev> <582256.patch.ae8a239d5401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582256#discussion_r4530005475
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -607,7 +607,7 @@ in
>      security.apparmor.includes."local/bin.transmission-daemon" = ''
>        ${config.systemd.services.transmission.environment.CURL_CA_BUNDLE} r,
>  
> -      owner ${cfg.home}/${settingsDir}/** rw,
> +      owner ${cfg.home}/${settingsDir}/** rwk,

```suggestion
      owner ${cfg.home}/${settingsDir}/** rw,
      owner ${cfg.home}/${settingsDir}/lock rwk,
```

I think the change was introduced in transmission/transmission#9022, in which case it should be enough to allow the actual lockfile to be locked.

With this change `nixosTests.transmission_4` still succeeds.
