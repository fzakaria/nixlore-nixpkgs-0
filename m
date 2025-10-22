From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 2.6.3 -> 2.8.0
Date: Wed, 22 Oct 2025 06:17:13 +0000
Message-ID: <446721.rc2450551614@nixpkgs.nixlore.dev>
In-Reply-To: <446721.rc2450249208@nixpkgs.nixlore.dev>
References: <446721@nixpkgs.nixlore.dev> <446721.rc2450249208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446721#discussion_r2450551614
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -53,282 +57,309 @@
> [...]
>    withNetfilter ? stdenv.hostPlatform.isLinux,
>    withNetworkViewer ? stdenv.hostPlatform.isLinux,
> +  withOtel ? true,
>    withSsl ? true,
>    withSystemdJournal ? stdenv.hostPlatform.isLinux,
>    withSystemdUnits ? stdenv.hostPlatform.isLinux,
>  }:
> -stdenv.mkDerivation (finalAttrs: {

I'm not sure how I can prevent this, the reason every line changed is because of the `lib.optionalAttrs (withOtel || withSystemdJournal)` at the bottom, which added indentation to every line. The change itself is not that large. I could create a PR where the cargo stuff is added and pull it out in a later PR to the optional attribute or create 2 commits in the PR to make it easier to review?
