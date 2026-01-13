From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Tue, 13 Jan 2026 06:02:21 +0000
Message-ID: <479022.rc2684955349@nixpkgs.nixlore.dev>
In-Reply-To: <479022.rc2683962011@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.rc2683962011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2684955349
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -92,6 +92,12 @@ in
>          HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
>          HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
>          HBOX_MODE = "production";
> +        # Fix this startup issue:
> +        #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
> +        HOME = "/var/lib/homebox";

Good catch! Fixed.
