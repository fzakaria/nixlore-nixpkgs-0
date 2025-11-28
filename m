From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Fri, 28 Nov 2025 00:49:42 +0000
Message-ID: <465340.c3587607626@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3587607626
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some more input seen while running under lldb. No exceptions or fatal errors observed, just the forever spinner:
```console
λ lldb ./result/bin/jellyfinmediaplayer
(lldb) target create "./result/bin/jellyfinmediaplayer"
Current executable set to '/Users/ian/git/nixpkgs/result/bin/jellyfinmediaplayer' (arm64).
(lldb) settings set target.process.stop-on-exec false
(lldb) r
Process 26773 launched: '/Users/ian/git/nixpkgs/result/bin/jellyfinmediaplayer' (arm64)
2025-11-28 09:48:08.628726+0900 .Jellyfin Media Player-wrapped[26773:25565651] Detected locale "C" with character encoding "US-ASCII", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
2025-11-28 09:48:08.768465+0900 .Jellyfin Media Player-wrapped[26773:25565651] [mpv] AppHub initialised
2025-11-28 09:48:08.768477+0900 .Jellyfin Media Player-wrapped[26773:25565651] [mpv] Initialising Input
2025-11-28 09:48:08.772370+0900 .Jellyfin Media Player-wrapped[26773:25565651] [mpv] AppHub functionality initialised
2025-11-28 09:48:08.773476+0900 .Jellyfin Media Player-wrapped[26773:25565651] [mpv] Initialising Input
Slot for host command missing, or has incorrect signature!
[26773:259:1128/094808.815905:ERROR:service_utils.cc(339)] Skia Graphite backend = "" not found - falling back to Ganesh!
[26773:259:1128/094808.816101:ERROR:service_utils.cc(339)] Skia Graphite backend = "" not found - falling back to Ganesh!
2025-11-28 09:48:09.119044+0900 .Jellyfin Media Player-wrapped[26773:25565765] [mpv] Initialising Input
2025-11-28 09:48:09.120110+0900 .Jellyfin Media Player-wrapped[26773:25565765] [mpv] AppHub functionality initialised
2025-11-28 09:48:09.174090+0900 .Jellyfin Media Player-wrapped[26773:25565766] [plugin] AddInstanceForFactory: No factory registered for id <CFUUID 0x600000734080> F8BB1C28-BAE8-11D6-9C31-00039315CD46
Detected locale "C" with character encoding "US-ASCII", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
```
