From: "Izumemori" <Izumemori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Sun, 16 Aug 2026 12:17:09 +0000
Message-ID: <539798.c5307390172@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-5307390172
X-GitHub-Login: Izumemori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So no ability to specify multiple versions? But since NixOS supports installing multiple versions of .NET SDK at once, this functionality should be also exposed to Godot Mono, I think. Because why is `dotnet` and, let's say, VSCode allowed to see multiple SDK versions, but Godot isn't?

You should be able to use `dotnetCorePackages.combinePackages` to use multiple sdks. But I agree that the _correct_ fix would be to drop the runtime dependency.

Either way the godot package, in it's current state, requires local patching for me to be usable until this or at least the approach allowing specifying an sdk is merged. I personally wouldn't mind either approach being merged. Both would help with the fundamental problem this package currently has. If using a `dotnet-sdk` attr gets it merged faster, do that.
