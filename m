From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 14:59:02 +0000
Message-ID: <456702.rc2478449681@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3399938620@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3399938620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2478449681
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      --set DISABLE_UPDATE_DESKTOP_DATABASE 1
> +      --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
> +    )
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      desktopName = "Deadlock Mod Manager";

```suggestion
      desktopName = "deadlock-mod-manager";
```

Probably safer since I'm not sure if apps tend to choke on spaces in desktop filenames. App launchers use `name` not `desktopName` anyway to display the app names.
