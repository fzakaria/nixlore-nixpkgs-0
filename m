From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Thu, 15 Jan 2026 14:31:22 +0000
Message-ID: <480061.rc2694621237@nixpkgs.nixlore.dev>
In-Reply-To: <480061.rc2691590098@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev> <480061.rc2691590098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061#discussion_r2694621237
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -2,37 +2,31 @@
> [...]
> -  doCheck = false;
> +  vendorHash = "sha256-ugJEw02jSsfObljDaup31zoQlf2HvwDRUljD7lp7Ys4=";
>  
>    subPackages = [ "cmd/mpd-mpris" ];
>  
> +  postPatch = ''
> +    substituteInPlace services/mpd-mpris.service --replace-fail "ExecStart=" "ExecStart=$out/bin/"
> +    substituteInPlace mpd-mpris.desktop --replace-fail "Exec=" "Exec=$out/bin/"

On my system, the following:

```
cat /run/current-system/sw/share/applications/*.desktop | grep 'Exec=' | cut -d= -f2 | grep '^/' | wc -l
```

Prints `21`, where the total number of `Exec=` lines is `211`. I agree that Nixpkgs is not consistent in this regard, but there's good reason to use relative paths in these desktop files. Let's discuss this more openly in a separate issue, and maybe invite people from discourse.
