From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: wrapped package not respecting overrides
Date: Sat, 27 Sep 2025 10:34:00 +0000
Message-ID: <446226.c3341488720@nixpkgs.nixlore.dev>
In-Reply-To: <446226@nixpkgs.nixlore.dev>
References: <446226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446226#issuecomment-3341488720
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The correct syntax is
> 
> pkgs.bitwig-studio.override {
>   bitwig-studio-unwrapped = pkgs.bitwig-studio-unwrapped.overrideAttrs {
>     src = ...;
>     version = ...;
>   };
> }
> 
> `.override` is for function args passed to `callPackage`, `.overrideAttrs` is for args passed to `mkDerivation`.

Wow, I did not know that. Thank you and thank goodness this exists!

I think this is an acceptable way to use this. I'll close.
