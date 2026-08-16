From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord, discord-canary: screensharing no longer works on Niri
Date: Sun, 16 Aug 2026 22:58:40 +0000
Message-ID: <553442.c5310104367@nixpkgs.nixlore.dev>
In-Reply-To: <553442@nixpkgs.nixlore.dev>
References: <553442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553442#issuecomment-5310104367
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the issue, it's my mistake. I made a line prefixing `$LD_LIBRARY_PATH` in the wrapper only be added if `useFHSEnv` was disabled, because it contained the `libPath` attribute not present when using that argument. But this also added the `/run/opengl-driver/lib` directory, and the `$out/opt/${binaryName}` directory, the latter of which seemingly included some necessary libraries bundled with Discord.

```
lib.strings.optionalString (!useFHSEnv)
  "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib"
```

Adding the line `--prefix LD_LIBRARY_PATH : $out/opt/${binaryName} \` fixed it for me personally. I am unsure if `/run/opengl-driver/lib` is also required, at least personally I can get screensharing working without it, but it may be required for something else or on another setup.
