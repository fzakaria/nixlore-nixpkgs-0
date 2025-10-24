From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libshumate: fix vapi file generation when cross compiling
Date: Fri, 24 Oct 2025 07:21:33 +0000
Message-ID: <449044.rc2459133902@nixpkgs.nixlore.dev>
In-Reply-To: <449044.rc2458985184@nixpkgs.nixlore.dev>
References: <449044@nixpkgs.nixlore.dev> <449044.rc2458985184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449044#discussion_r2459133902
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libshumate/package.nix b/pkgs/by-name/li/libshumate/package.nix
> @@ -37,6 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # Required for cross-compiled libshumate to get $dev/share/vala/vapi/shumate-1.0.{deps,vapi}
> +      # https://gitlab.gnome.org/GNOME/libshumate/-/merge_requests/263
> +      url = "https://gitlab.gnome.org/GNOME/libshumate/-/commit/0d29ec4d47d5590b69844629e2383b6220807278.patch";
> +      name = "meson: use `find_program` instead of `dependency` for vapigen";

> Does Nix really allow backticks?

it seems to replace all "special" characters with hyphens, whenever they'd occur in something like a path.

i've fixed the name to be less surprising though.
