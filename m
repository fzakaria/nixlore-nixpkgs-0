From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Tue, 06 Oct 2026 08:03:39 +0000
Message-ID: <569341.rc4192931155@nixpkgs.nixlore.dev>
In-Reply-To: <569341.rc4190526090@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev> <569341.rc4190526090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#discussion_r4192931155
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
> @@ -19,6 +19,20 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-LwEUNBQ7BUyoTm8tBgE4hwL7AbimCY/grQus8lWSI/M=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # Require C++20 for abseil-cpp 202608.
> +      url = "https://github.com/OpenVPN/gdbuspp/commit/7462325fb03d318658eaa9fecfc34f46cc5705fc.patch";

It would be nice then to have a presubmit that overlays `fetchpatch2` with a wrapper that injects an assertion, or something similar, to detect at least this GitHub use case (which is probably the most common domain for patches anyway.)

Or as you said, a version that solves the problems of both :) But thanks for the tip. I'll keep that in mind.
