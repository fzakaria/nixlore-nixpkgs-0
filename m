From: "milomc123" <milomc123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 11:41:02 +0000
Message-ID: <468068.rc2596251775@nixpkgs.nixlore.dev>
In-Reply-To: <468068.rc2596204027@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.rc2596204027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596251775
X-GitHub-Login: milomc123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    substituteInPlace $out/share/polkit-1/actions/org.startup_disk.StartupDisk.policy \
> +      --replace-fail /usr $out
> +
> +    substituteInPlace $out/share/applications/org.startup_disk.StartupDisk.desktop \
> +      --replace-fail "Exec=pkexec startup-disk" "Exec=pkexec $out/bin/startup-disk"

Done, I made the PolKit policy file point to `/run/current-system/sw/bin/startup-disk` instead of `$out/bin/startup-disk`, so it still picks it up when ran as `pkexec startup-disk`.
