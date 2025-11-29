From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amoebax: init at 0.2.1
Date: Sat, 29 Nov 2025 10:24:11 +0000
Message-ID: <465087.rc2572941589@nixpkgs.nixlore.dev>
In-Reply-To: <465087.rc2571680485@nixpkgs.nixlore.dev>
References: <465087@nixpkgs.nixlore.dev> <465087.rc2571680485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465087#discussion_r2572941589
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amoebax/package.nix b/pkgs/by-name/am/amoebax/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +      You can play as Kim or Tom against six cute creatures controlled by the
> +      amoebas or you can play up to four players in a tournament to check out
> +      who is the amoebas' master.
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "amoebax";
> +    maintainers = with lib.maintainers; [ colinsane ];

upstream publishes prebuilt binaries for Windows, Mac, Linux, and a couple other platforms; the inputs to `amoebax` all have `meta.platform = lib.platforms.all`. so i've set `platforms = lib.platforms.all` as that's what the application _should_ be capable of building for.

but i only have the capacity to actually validate x86_64 linux and aarch64 linux. i've set `meta.broken = darwin` in response to the demonstrated build failure [above](https://github.com/NixOS/nixpkgs/pull/465087#issuecomment-3582785240). that leaves windows as unknown. not sure exactly what the conventions are here.
