From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 12:46:22 +0000
Message-ID: <460892.c3521758759@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3521758759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without yt-dlp-ejs:

```
 ➜ ./result/bin/yt-dlp https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] Extracting URL: https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] OGc9W-_C9u0: Downloading webpage
[youtube] OGc9W-_C9u0: Downloading tv client config
[youtube] OGc9W-_C9u0: Downloading player 7f3b257d-main
[youtube] OGc9W-_C9u0: Downloading tv player API JSON
[youtube] OGc9W-_C9u0: Downloading android sdkless player API JSON
[youtube] [jsc:deno] Solving JS challenges using deno
WARNING: [youtube] [jsc] Remote components challenge solver script (deno) and NPM package (deno) were skipped. These may be required to solve JS challenges. You can enable these downloads with  --remote-components ejs:github  (recommended) or  --remote-components ejs:npm , respectively. For more information and alternatives, refer to  https://github.com/yt-dlp/yt-dlp/wiki/EJS
WARNING: [youtube] OGc9W-_C9u0: Signature solving failed: Some formats may be missing. Ensure you have a supported JavaScript runtime and challenge solver script distribution installed. Review any warnings presented before this message. For more details, refer to  https://github.com/yt-dlp/yt-dlp/wiki/EJS
WARNING: [youtube] OGc9W-_C9u0: n challenge solving failed: Some formats may be missing. Ensure you have a supported JavaScript runtime and challenge solver script distribution installed. Review any warnings presented before this message. For more details, refer to  https://github.com/yt-dlp/yt-dlp/wiki/EJS
[info] OGc9W-_C9u0: Downloading 1 format(s): 139
[download] Sleeping 5.00 seconds as required by the site...
[download] Destination: Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].m4a
[download] 100% of    2.52MiB in 00:00:00 at 6.88MiB/s
[FixupM4a] Correcting container of "Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].m4a"
```

With yt-dlp-ejs:

```
 ➜ ./result/bin/yt-dlp https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] Extracting URL: https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] OGc9W-_C9u0: Downloading webpage
[youtube] OGc9W-_C9u0: Downloading tv client config
[youtube] OGc9W-_C9u0: Downloading player 1898687b-main
[youtube] OGc9W-_C9u0: Downloading tv player API JSON
[youtube] OGc9W-_C9u0: Downloading android sdkless player API JSON
[youtube] [jsc:deno] Solving JS challenges using deno
[info] OGc9W-_C9u0: Downloading 1 format(s): 399+251
[download] Sleeping 4.00 seconds as required by the site...
[download] Destination: Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f399.mp4
[download] 100% of   23.34MiB in 00:00:00 at 23.52MiB/s
[download] Destination: Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f251.webm
[download] 100% of    6.63MiB in 00:00:00 at 86.88MiB/s
[Merger] Merging formats into "Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].webm"
Deleting original file Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f399.mp4 (pass -k to keep)
Deleting original file Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f251.webm (pass -k to keep)
```

I would call that success. 🎉
