From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 12 Sep 2026 20:03:38 +0000
Message-ID: <547702.rc3997392469@nixpkgs.nixlore.dev>
In-Reply-To: <547702.rc3982140944@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.rc3982140944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3997392469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/music-assistant-models/default.nix b/pkgs/development/python-modules/music-assistant-models/default.nix
> @@ -43,6 +44,8 @@ buildPythonPackage (finalAttrs: {
>      anyascii
>      mashumaro
>      orjson
> +    # TODO: remove when home-assistant updated to at least this version, too
> +    (if lib.versionAtLeast finalAttrs.version "1.1.189" then anyascii else unidecode)

We just waited long enough that home-assistant updated and we no longer need this.
