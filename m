From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: make authproto_{pamtester,htacceess} optional
Date: Tue, 09 Jun 2026 23:48:26 +0000
Message-ID: <519515.rc3384542874@nixpkgs.nixlore.dev>
In-Reply-To: <519515.rc3367841657@nixpkgs.nixlore.dev>
References: <519515@nixpkgs.nixlore.dev> <519515.rc3367841657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519515#discussion_r3384542874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
> @@ -22,6 +20,10 @@
>    xscreensaver ? null,
>    withDocs ? false,
>    pandoc ? null,
> +  withHtaccess ? false,
> +  apacheHttpd ? null,

Doing `? null` for packages that always exist is a legacy anti pattern and should be removed everywhere as it just hides errors when the package is being renamed or removed.
