From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libshumate: fix vapi file generation when cross compiling
Date: Fri, 24 Oct 2025 05:58:53 +0000
Message-ID: <449044.rc2458985184@nixpkgs.nixlore.dev>
In-Reply-To: <449044.patch.6ee69dd64753@nixpkgs.nixlore.dev>
References: <449044@nixpkgs.nixlore.dev> <449044.patch.6ee69dd64753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449044#discussion_r2458985184
X-GitHub-Login: jtojnar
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

This name is weird. Does Nix really allow backticks?
