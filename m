From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 14:07:27 +0000
Message-ID: <474456.rc2679579000@nixpkgs.nixlore.dev>
In-Reply-To: <474456.patch.4eb2f4eb3931@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.patch.4eb2f4eb3931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679579000
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -45,6 +45,7 @@
>  assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
>  
>  let
> +  dbus' = dbus.override { enableSystemd = false; };

In a [previous commit](https://github.com/NixOS/nixpkgs/pull/474456/commits/2f337682c427278f27525ffdaad2f38aa9c78578) you removed this from all-packages, I don't think that changes belongs there if you add it back here.
