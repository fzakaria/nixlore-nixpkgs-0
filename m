From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Fri, 22 Aug 2025 00:24:40 +0000
Message-ID: <435341.c3212555594@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3212555594
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out what's going on.  The `apphost` from the source-built sdk in nixpkgs is not patched to help it find libssl, because it's not needed when running on a source-built runtime.  The binary `apphost` from nuget _is_ patched, so it will find libssl from /nix/store regardless of what runtime it's using.

Could you try running it with `LD_LIBRARY_PATH=/lib:/usr/lib`?  I think the default system linker will search those paths automatically, but the one from nixpkgs will not.

I can reproduce this on old versions of `roslyn-ls` by building it with the `sdk_9_0-source`, and I can resolve it on this version by using `sdk_10_0-bin`.

How important is it for you to mix SDKs like this?  It should work if you use e.g. `nix shell nixpkgs#roslyn-ls nixpkgs#dotnet-sdk_9`.
