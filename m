From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups-pdf: funny module system eval error
Date: Sat, 30 Aug 2025 08:26:38 +0000
Message-ID: <438459.c3239090451@nixpkgs.nixlore.dev>
In-Reply-To: <438459@nixpkgs.nixlore.dev>
References: <438459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438459#issuecomment-3239090451
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be slight regression introduced by #391544. 
I will try to debug this in a couple of hours later when i get home today if this is something we did wrong in lib, or if the module itself needs fixing.

So far i could narrow it down to the `UserUMask` option type, which is a freeformOption. 
Either type used seem to doesn't match the value.
Previously it was fine.. Returned the first defintion without merging, silently skipping merging. (We could hotfix by doing the same again)

https://github.com/NixOS/nixpkgs/blob/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5/lib/types.nix#L1396C15-L1396C39

We made this a bit stricter now, throwing an error, because we epxect the caller now to not access value, when the type doesn't match.
