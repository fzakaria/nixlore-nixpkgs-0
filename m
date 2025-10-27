From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Mon, 27 Oct 2025 17:51:02 +0000
Message-ID: <456060.rc2466561242@nixpkgs.nixlore.dev>
In-Reply-To: <456060.rc2464658971@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev> <456060.rc2464658971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#discussion_r2466561242
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -29,18 +29,6 @@ let
> [...]
> -      suffix ? "",
> -    }:
> -    let
> -      p = "${prefix}transmission${suffix}";
> -      p3 = "${prefix}transmission_3${suffix}";
> -      p4 = "${prefix}transmission_4${suffix}";
> -    in
> -    "${p} has been renamed to ${p3} since ${p4} is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)";

This PR is downstream of my work on https://github.com/NixOS/nixpkgs/pull/456065 – the alias processing script can’t handle this kind of fancy stuff, unfortunately. So we shouldn’t put this back in, I think. Structured aliases a la https://github.com/NixOS/nixpkgs/pull/442066 should make this kind of thing much nicer by ~26.05.
