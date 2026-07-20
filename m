From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 12:40:08 +0000
Message-ID: <543550.rc3614323301@nixpkgs.nixlore.dev>
In-Reply-To: <543550.rc3613954233@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.rc3613954233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3614323301
X-GitHub-Login: geri1701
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

This is a bug fix rather than a feature. With Mopidy 4, `ModelJSONEncoder` is unavailable, so 4.0.2 passes a Pydantic `Track` to `json.dump(..., cls=None)` and raises `TypeError` when caching metadata. Upstream had already merged #262 for this, but a later branch merge overwrote the serialization code while retaining its test and changelog entry. https://github.com/natumbri/mopidy-youtube/pull/265 restores the version-specific serialization and strengthens the test to parse the generated JSON. The targeted cache/schema tests pass against both Mopidy 3.4.2 and 4.0.1, and the final nixpkgs review builds all 21 supported packages.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
