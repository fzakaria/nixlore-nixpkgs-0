From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Thu, 10 Dec 2026 00:07:43 +0000
Message-ID: <599772.rc4865583090@nixpkgs.nixlore.dev>
In-Reply-To: <599772.patch.5c016d313d55@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev> <599772.patch.5c016d313d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772#discussion_r4865583090
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210000743.Q1orjqiHQooeJwdOWibU2WGufbQNRO9DyW45OuJt05M@z>

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -578,14 +612,7 @@ buildStdenv.mkDerivation {
>      zip
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    (
> -      if lib.versionAtLeast version "145" then

Oh this change also switched the sdk version for 140 esr build (26.11 doesn't have this old build so it's not a problem there). I'll revert this change back.
