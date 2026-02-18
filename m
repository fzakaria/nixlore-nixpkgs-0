From: "Bastian" <Bastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: fix crash due to missingGTK3 schema
Date: Wed, 18 Feb 2026 12:48:32 +0000
Message-ID: <491400.rc2822168713@nixpkgs.nixlore.dev>
In-Reply-To: <491400.rc2819287125@nixpkgs.nixlore.dev>
References: <491400@nixpkgs.nixlore.dev> <491400.rc2819287125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491400#discussion_r2822168713
X-GitHub-Login: Bastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -149,6 +149,7 @@ lib.trivial.pipe super [
>          gtk_update_icon_cache = "${gtk4.out}/bin/gtk4-update-icon-cache";
>          update_desktop_database = "${desktop-file-utils.out}/bin/update-desktop-database";
>          nautilus_gsettings_path = glib.getSchemaPath nautilus;
> +        gtk3_gsettings_path = glib.getSchemaPath gtk3;

Agreed, this seems to be the better solution.

I've created a MR for the project (https://gitlab.com/smedius/desktop-icons-ng/-/merge_requests/775) and updated this PR accordingly.
