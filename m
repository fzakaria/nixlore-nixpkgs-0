From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 11:49:17 +0000
Message-ID: <468068.rc2596255837@nixpkgs.nixlore.dev>
In-Reply-To: <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596255837
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 res/org.startup_disk.StartupDisk.desktop -t $out/share/applications/
> +    install -Dm644 res/org.startup_disk.StartupDisk.svg -t $out/share/icons/hicolor/scalable/apps/
> +    install -Dm644 res/org.startup_disk.StartupDisk.metainfo.xml -t $out/share/metainfo/
> +    install -Dm644 res/org.startup_disk.StartupDisk.policy -t $out/share/polkit-1/actions/
> +  '';
> +
> +  fixupPhase = ''

Right... I missed that last way around, but this should probably be in `postFixup` or `postPatch`, otherwise you're overriding the default `fixupPhase` stuff
