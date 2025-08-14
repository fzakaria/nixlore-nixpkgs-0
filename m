From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Thu, 14 Aug 2025 11:51:30 +0000
Message-ID: <431307.rc2276409002@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2269939033@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2269939033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2276409002
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -95,34 +98,21 @@ stdenv.mkDerivation {
> [...]
> -          "Applications/flameshot.app/Contents/MacOS/flameshot"
> -        else
> -          "bin/flameshot";
> -    in
> -    ''
> -      wrapProgram $out/${binary} \
> -        ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
> -        ''${qtWrapperArgs[@]}

In the end I kept this snippet because otherwise the program was being packaged without some necessary Qt libraries, leading to issues on Darwin such as invisible icon, and likely other reported issues.
