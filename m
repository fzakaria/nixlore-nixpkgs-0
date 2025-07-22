From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: add config for private files directory
Date: Tue, 22 Jul 2025 13:44:23 +0000
Message-ID: <427260.rc2222589486@nixpkgs.nixlore.dev>
In-Reply-To: <427260.rc2221120951@nixpkgs.nixlore.dev>
References: <427260@nixpkgs.nixlore.dev> <427260.rc2221120951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427260#discussion_r2222589486
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -80,6 +80,13 @@ let
>            '';
>          };
>  
> +        privateFilesDir = mkOption {
> +          type = types.path;
> +          default = "/var/lib/drupal/${name}/private";

Interesting! I can see [this option flag](https://linux-audit.com/systemd/settings/units/privateusers/) you can pass to systemd, like you were saying, which looks like the correct thing. I assume this would go into the `drupal-init-*` service, so as to make the script execute under a private user. 

However, this [gist](https://gist.github.com/ageis/f5595e59b1cddb1513d1b425a323db04) makes me think it may not be the right option. Using that option doesn't create any directories on its own, but when added to a unit file, any files, or objects created by that service (run as the root user) will only be accessible by that service and no one else. Since this is a oneshot service, we wouldn't really expect it to re-use it to manage the directory. I may be misunderstanding how to use this, however. Do you have a pattern in mind that would fit better?
