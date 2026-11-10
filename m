From: "mads256h" <mads256h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Apparmor: Allow locking config dir
Date: Tue, 10 Nov 2026 20:45:02 +0000
Message-ID: <582256.rc4530306315@nixpkgs.nixlore.dev>
In-Reply-To: <582256.rc4530005475@nixpkgs.nixlore.dev>
References: <582256@nixpkgs.nixlore.dev> <582256.rc4530005475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582256#discussion_r4530306315
X-GitHub-Login: mads256h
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

Yeah you are right. I missed the lock file. I thought it locked on the directory which makes no sense.
