From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.28.0 -> 8.29.0
Date: Sun, 04 Oct 2026 15:15:42 +0000
Message-ID: <569483.rc4178213706@nixpkgs.nixlore.dev>
In-Reply-To: <569483.patch.c1dee2b80125@nixpkgs.nixlore.dev>
References: <569483@nixpkgs.nixlore.dev> <569483.patch.c1dee2b80125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569483#discussion_r4178213706
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -95,6 +96,13 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    # --warning-suppression-mappings is a Clang-only option.
> +    (fetchpatch2 {
> +      name = "signal-webrtc-pr-180.patch";
> +      url = "https://github.com/signalapp/webrtc/pull/180.patch?full_index=1";

Patches from unmerged PRs should be vendored, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#vendoring-patches.
