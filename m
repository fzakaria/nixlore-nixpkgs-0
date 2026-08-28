From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Fri, 28 Aug 2026 09:46:13 +0000
Message-ID: <481112.rc3879612205@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3879612205
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -90,9 +100,12 @@ let
>    # but those translations are not versioned/stable. For that reason
>    # we take them from the nearest release tarball instead:
>    locales = fetchzip {
> -    url = "https://ftp.gnu.org/gnu/grub/grub-2.12.tar.gz";
> -    hash = "sha256-IoRiJHNQ58y0UhCAD0CrpFiI8Mz1upzAtyh5K4Njh/w=";
> +    url = "https://ftp.gnu.org/gnu/grub/grub-${version}.tar.gz";

Seems this URL is a problem:

       > trying https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz
       > curl: (28) Failed to connect to ftp.gnu.org:443 after 134677 ms: Could not connect to server
       > Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
       > curl: (28) Failed to connect to ftp.gnu.org:443 after 134165 ms: Could not connect to server
       > Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
       > curl: (28) Failed to connect to ftp.gnu.org:443 after 135212 ms: Could not connect to server
       > Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
       > curl: (28) Failed to connect to ftp.gnu.org:443 after 135259 ms: Could not connect to server
       > error: cannot download source from any mirror

Would have need to revert this PR to unblock kernel updates that are merged via staging-nixos (https://github.com/NixOS/nixpkgs/pull/557299) but as this PR is the only change in staging-nixos I'll just bypass it.
