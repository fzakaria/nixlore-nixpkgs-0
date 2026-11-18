From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: give Prism stable java paths
Date: Wed, 18 Nov 2026 06:15:44 +0000
Message-ID: <578739.c6970777410@nixpkgs.nixlore.dev>
In-Reply-To: <578739@nixpkgs.nixlore.dev>
References: <578739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578739#issuecomment-6970777410
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer this being fixed in prismlauncher, personally. Having the version numbers sometimes appear partially wrong would be really confusing.

I think this is fundamentally a NixOS packaging issue rather than something that should require changes upstream in Prism Launcher.

The problem is that Java runtime paths provided through Nixpkgs point directly into the Nix store, and those paths change when the packages are updated. Prism Launcher retains the paths it discovers, so those references can become stale after an update. Putting Nix store paths in the UI is bad UX; the store isn't meant to be something users interact with directly.

NixOS should provide stable Java executable paths, or make the desired Java runtimes available through `PATH`, and package Prism Launcher accordingly. I don't think we should introduce additional complexity or a maintenance burden upstream to accommodate a distro-specific filesystem model, particularly when NixOS is a relatively niche desktop platform.

My understanding is that the `jdks` argument primarily exists to make Java versions discoverable to Prism Launcher. If that functionality can instead be provided through stable paths or `PATH`, I think that's better.

I'm concerned about stale runtimes remaining selectable or being used unintentionally after security updates.
