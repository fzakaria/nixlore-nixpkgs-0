From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_0: 4.0.3 -> 4.0.4
Date: Tue, 12 May 2026 05:03:09 +0000
Message-ID: <519212.rc3223824449@nixpkgs.nixlore.dev>
In-Reply-To: <519212.patch.1eb8919b259d@nixpkgs.nixlore.dev>
References: <519212@nixpkgs.nixlore.dev> <519212.patch.1eb8919b259d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519212#discussion_r3223824449
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -181,6 +181,8 @@ let
>              // lib.optionalAttrs docSupport {
>                # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
>                NROFF = "${groff}/bin/nroff";
> +              # RDoc parses referenced source files with the locale encoding.
> +              LANG = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";

can you add version guard here ( i assume it only applies to 4.0 branch ? that way we can reduce number of rebuilds and target master
