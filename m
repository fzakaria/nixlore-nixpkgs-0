From: "ksil" <ksil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20250821.00 -> 20260214.00
Date: Sun, 15 Feb 2026 15:12:40 +0000
Message-ID: <490517.rc2809535724@nixpkgs.nixlore.dev>
In-Reply-To: <490517.rc2808662191@nixpkgs.nixlore.dev>
References: <490517@nixpkgs.nixlore.dev> <490517.rc2808662191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490517#discussion_r2809535724
X-GitHub-Login: ksil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "MANDIR=$(out)/share/man"
>      "SYSTEMDDIR=$(out)/etc/systemd/system"
>      "PRESETDIR=$(out)/etc/systemd/system-preset"
> +    "GOOGLEUSERSDIR=$(out)/google-users.d" # A readme is installed to this directory

Thanks for the question, @drupol. This bump includes an upstream PR (see link above) that tries to install a readme to the `/var/google-users.d` directory, which is of course not allowed in the nix sandbox. The lack of this readme should pose no issues to the operation of the oslogin binaries in practice (see, for example, the [google_oslogin](https://github.com/NixOS/nixpkgs/blob/9b37224e98a34f5ef522e6a4697bebaa88794c33/nixos/modules/security/google_oslogin.nix#L72) module). I can also confirm this is the case because I tested this on our own GCE instances.
