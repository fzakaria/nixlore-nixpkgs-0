From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 01:20:31 +0000
Message-ID: <509346.rc3097360847@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3095390810@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3095390810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3097360847
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      };
> +
> +      # Main WSGI service — starts after setup completes.
> +      systemd.services.linkding = {
> +        description = "linkding bookmark manager";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "linkding-setup.service" ];
> +        requires = [ "linkding-setup.service" ];

That's interesting, I had an issue when testing, and removing the requires and remainafterexit options fixed it. I'll defer to you on this then!

(to elaborate, the issue was that the setup process did not write the secret key, necessitating a restart of everything which was annoying. I don't think it was an issue with my test setup, since it's a bog standard test VM setup running qemu, but I'm not sure what the issue would be then.)
