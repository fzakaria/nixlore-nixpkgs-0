From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sat, 05 Sep 2026 00:26:41 +0000
Message-ID: <552984.rc3938806841@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938806841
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

How is it supposed to be used to actually share media that aurral downloaded with consuming apps? AFAIU you are creating the directory as aurral:aurral owned. Are consumers supposed to be added to aurral group?

Even if they are added to aurral, since your umask is 0077, all files that aurral will create will not be accessible to consumers.

---

While on this topic, I think it would be better if this module has a native downloadDir option instead of relying on a variable. It was already suggested before I think.
