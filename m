From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 14:55:40 +0000
Message-ID: <513691.rc3189423318@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.47973f8432fc@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.47973f8432fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3189423318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
> @@ -39,7 +28,6 @@ in
>  
>  assert monolithic -> !client && !enableDaemon;
>  assert client || enableDaemon -> !monolithic;
> -assert !buildClient -> !withKDE; # KDE is used by the client only
>  
>  let
>    edf = flag: feature: [ ("-D" + feature + (if flag then "=ON" else "=OFF")) ];

nit: not ideal that we remove this feature and we could use a lib function here, but I am going to accept that and leaving that for another PR. :)
