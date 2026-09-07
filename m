From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Mon, 07 Sep 2026 02:25:09 +0000
Message-ID: <552984.rc3946115437@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938806841@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938806841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3946115437
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +      confinement.enable = true;
> +    };
> +
> +    systemd.tmpfiles.settings."10-aurral" = lib.mkIf (cfg.environment ? DOWNLOAD_FOLDER) {
> +      ${cfg.environment.DOWNLOAD_FOLDER}.d = {
> +        inherit (cfg) user group;
> +        mode = "0770";

I am not sure 774 on the directory is enough: new files will be created using the **umask** of the process which is currently set to produce 700 files (not available for reading by anyone but the user of aurral process itself) - which is not going to work for downloaded files.

---

We can keep `downloadDir` discussion out of scope. But basic access for download directory files created by the service should be fixed / confirmed.
