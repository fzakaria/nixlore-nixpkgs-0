From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/servarr: disable dotnet diagnostic port
Date: Mon, 28 Sep 2026 01:40:56 +0000
Message-ID: <547611.c5861815205@nixpkgs.nixlore.dev>
In-Reply-To: <547611@nixpkgs.nixlore.dev>
References: <547611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547611#issuecomment-5861815205
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good, thanks for noticing this in the first place.

> I can't find this in the documentation I linked, where did you see it? Searching for "profiler" in the page doesn't yield any results

It's [here](https://github.com/dotnet/docs/blob/main/docs/core/runtime-config/debugging-profiling.md#enable-diagnostics) in the docs. Kinda buried because it's on the runtime-config page instead of the diagnostic-port page.

> For instance, mkServarrSettingsEnvVars has settings in the name, which implies it only converts the settings to env vars. I think it would be unintuitive if it returned additional env vars too.

Agreed that it would not make sense to force it in there. I was thinking more along the lines of creating a new sibling to the various `mkServarr*` functions, something like `mkDotnetEnvVars`, and then appending that in each module like
```nix
environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings // servarr.mkDotnetEnvVars
```
mutatis mutandis.
