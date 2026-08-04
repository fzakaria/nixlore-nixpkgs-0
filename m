From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_9: init at 9.0
Date: Tue, 04 Aug 2026 20:56:19 +0000
Message-ID: <549282.rc3716121701@nixpkgs.nixlore.dev>
In-Reply-To: <549282.patch.6c619e9e6488@nixpkgs.nixlore.dev>
References: <549282@nixpkgs.nixlore.dev> <549282.patch.6c619e9e6488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549282#discussion_r3716121701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -829,6 +838,7 @@ stdenv.mkDerivation (
>        in
>        "remove-references-to ${lib.concatMapStringsSep " " (o: "-t ${o}") toStrip} config.h";
>  
> +    __structuredAttrs = versionAtLeast version "9";

Why not
```suggestion
    __structuredAttrs = true;
```
on staging?
