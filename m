From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: fix SDL3 runtime dependency
Date: Sat, 15 Aug 2026 16:36:18 +0000
Message-ID: <550482.r4944253906@nixpkgs.nixlore.dev>
In-Reply-To: <550482@nixpkgs.nixlore.dev>
References: <550482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550482#pullrequestreview-4944253906
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the ping, I forgot to check this :)

On master for me on X11, SDL3 is loaded, because it's bundled in a NuGet package:
```
2026-08-15 15:04:45 [verbose]: SDL3 Initialized
2026-08-15 15:04:45 [verbose]: SDL3 Version: 3.5.0
2026-08-15 15:04:45 [verbose]: SDL3 Revision: SDL-3.5.0-f0e99e7
2026-08-15 15:04:45 [verbose]: SDL3 Video driver: x11
```

I'm not sure why it's not the case on Wayland (maybe some X11 dependencies pull something in that detect SDL3?), but we should use your approach regardless where we prefer the nixpkgs provided libraries over vendored ones.

I haven't tested it on Wayland but I believe it fixes the problem, a second verification from someone else would be helpful.

I only verified that the current change replaces the current vendored SDL3 library with the nixpkgs provided and the binary still works on X11 (and fails if SDL3 is removed):
```
2026-08-15 16:43:05 [verbose]: SDL3 Initialized
2026-08-15 16:43:05 [verbose]: SDL3 Version: 3.4.12
2026-08-15 16:43:05 [verbose]: SDL3 Revision: SDL-3.4.12-GIT-NOTFOUND
2026-08-15 16:43:05 [verbose]: SDL3 Video driver: x11
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
