From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: various fixes to binutils, gcc and libc's
Date: Wed, 02 Dec 2026 19:34:15 +0000
Message-ID: <594495.rc4774877298@nixpkgs.nixlore.dev>
In-Reply-To: <594495.rc4764735265@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev> <594495.rc4764735265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495#discussion_r4774877298
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
> @@ -41,10 +42,12 @@ let
>  
>    configureFlags = [
>      # otherwise the binary links dynamically and pulls gcc into the closure
> +    "CFLAGS=-Wno-discarded-qualifiers"
>      "LDFLAGS=--static"

Good point. Done, and rebased.
