From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: select ffmpeg by the libavcodec each browser prefers
Date: Wed, 26 Aug 2026 20:47:59 +0000
Message-ID: <554652.rc3866603865@nixpkgs.nixlore.dev>
In-Reply-To: <554652.patch.91d722aaccbc@nixpkgs.nixlore.dev>
References: <554652@nixpkgs.nixlore.dev> <554652.patch.91d722aaccbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554652#discussion_r3866603865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -91,9 +91,10 @@ let
> [...]
>        # explicit browser support; keep versioned pins here (never the ffmpeg alias)
> -      # and add a tier when a release gains the next ABI. 146 added libavcodec 62
> -      # (https://bugzilla.mozilla.org/show_bug.cgi?id=1962139), not uplifted to ESR 140.
> -      ffmpegPackage = if lib.versionAtLeast browser.version "146" then ffmpeg_8 else ffmpeg_7;
> +      # and add a tier when a release gains the next ABI.
> +      # libavcodec 62: 146 (bug 1962139), uplifted to ESR 140.11 (bug 2036244).
> +      # libavcodec 63: 154 (bug 2057577), uplifted to ESR 153.1 (bug 2057577).
> +      ffmpegPackage = if lib.versionAtLeast browser.version "153.1" then ffmpeg_9 else ffmpeg_8;

```suggestion
      # libavcodec 62: 146 (bug 1962139), uplifted to ESR 140.10.2 (bug 2036244).
      # libavcodec 63: 154 (bug 2057577), uplifted to ESR 153.1 (bug 2057577).
      ffmpegPackage = if lib.versionAtLeast browser.version "153.1" then ffmpeg_9 else ffmpeg_8;
```

See https://github.com/mozilla-firefox/firefox/commits/FIREFOX_140_10_1esr_RELEASE/
