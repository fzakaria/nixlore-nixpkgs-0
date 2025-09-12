From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Fri, 12 Sep 2025 14:09:23 +0000
Message-ID: <442115.c3285445596@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3285445596
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run github:nixos/nixpkgs/nixos-25.05#yt-dlp -- --embed-thumbnail https://soundcloud.com/studiokolomna/18-heroic-trailer
[soundcloud] Extracting URL: https://soundcloud.com/studiokolomna/18-heroic-trailer
[soundcloud] studiokolomna/18-heroic-trailer: Downloading info JSON
[soundcloud] 878215225: Downloading original download format info JSON
WARNING: [soundcloud] Original download format is only available for registered users. Use --cookies, --cookies-from-browser, --username and --password, --netrc-cmd, or --netrc (soundcloud) to provide account credentials. See  https://github.com/yt-dlp/yt-dlp/wiki/FAQ#how-do-i-pass-cookies-to-yt-dlp  for how to manually pass cookies
[soundcloud] 878215225: Downloading hls_aac format info JSON
[soundcloud] 878215225: Downloading hls_mp3 format info JSON
[soundcloud] 878215225: Downloading http_mp3 format info JSON
[soundcloud] 878215225: Downloading hls_opus format info JSON
[info] 878215225: Downloading 1 format(s): hls_aac_160k
[info] Downloading video thumbnail original ...
[info] Writing video thumbnail original to: Heroic Trailer [878215225].jpg
[hlsnative] Downloading m3u8 manifest
[hlsnative] Total fragments: 18
[download] Destination: Heroic Trailer [878215225].m4a
[download] 100% of    3.46MiB in 00:00:01 at 1.78MiB/s
[FixupM4a] Correcting container of "Heroic Trailer [878215225].m4a"
[EmbedThumbnail] mutagen: Adding thumbnail to "Heroic Trailer [878215225].m4a"
```

I can't repro this error. Maybe something is wrong with your config, I see you have both stable and unstable channels in your list. Or the file isn't getting downloaded properly 🤷 

Either way, "mutagen not found" is a misleading _upstream_ error, the real error is found in the lines prior (i.e. the downloaded file is somehow invalid), and probably their code doesn't do a sanity check on the error message.

You might also want to check what version you have installed (`yt-dlp --version`), as `2025.09.05` works just fine for me.
