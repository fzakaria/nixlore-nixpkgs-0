From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 11:26:09 +0000
Message-ID: <543550.rc3613898998@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3613898998
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -27,6 +31,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>        --replace-fail 'patcher = mock.patch.object(youtube, "youtube_dl", spec=youtube_dl)' \
>        'patcher = mock.patch.object(youtube, "youtube_dl", spec=yt_dlp)' \
>        --replace-fail '"youtube_dl_package": "youtube_dl",' '"youtube_dl_package": "yt_dlp",'
> +    substituteInPlace tests/test_extension.py \
> +      --replace-fail 'assert "musicapi_cookie" in schema' 'assert "musicapi_cookiefile" in schema'

Why is this needed? If it's broken upstream, I think it would be good to fetch a patch from a pull request that fixes it, to clarify that upstream has the intent to include the change.
