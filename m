From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Mon, 27 Oct 2025 07:27:09 +0000
Message-ID: <456060.rc2464658971@nixpkgs.nixlore.dev>
In-Reply-To: <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev> <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#discussion_r2464658971
X-GitHub-Login: doronbehar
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

Hmm maybe simply make this function a `throw` a different text and still keep the signature of it for the later aliases?
