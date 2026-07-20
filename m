From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 11:34:32 +0000
Message-ID: <543550.rc3613954233@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3613954233
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -9,16 +9,20 @@
> [...]
> +  src = fetchPypi {
> +    pname = "mopidy_youtube";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-KgD6cE10efNPyP0XWkpSl386Vgw+ad7Ogqo96ZGJs7w=";
>    };
>  
> +  patches = [
> +    # Remove when upstream serializes cache metadata without ModelJSONEncoder.

Is there a pull request for it, or at least something that shows upstream has the intent to include this change? The patch looks like a feature to me, not a patch that is needed for Nixpkgs compatibility, or a bugfix that is merged upstream but not yet released. (Or am I misunderstanding that?) I don’t think Nixpkgs should include arbitrary package modifications, if people want them they can override the package in their personal setup. If this is something that upstream has accepted already, then using `fetchpatch` to fetch it from an authoritative source clarifies that.
