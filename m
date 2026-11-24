From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: Add wrapGAppsHook3 to avoid crash on GNOME when opening file dialogue
Date: Tue, 24 Nov 2026 20:30:44 +0000
Message-ID: <592599.c7143658384@nixpkgs.nixlore.dev>
In-Reply-To: <592599@nixpkgs.nixlore.dev>
References: <592599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592599#issuecomment-7143658384
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first reaction was that it's unnecessary since sioyek is a qt app (https://github.com/ahrm/sioyek/issues/1456) but https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1004383128 says

> Finally, Qt uses GTK file chooser in some desktop environments, which basically requires all Qt apps to use `wrapGAppsHook` too to avoid crashing. The alternative would be [hardcoding](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c) the schema path in GTK, which would prevent unwrapped apps from crashing but they might still be rendered improperly since the wrapper is also needed for rendering SVG icons by GTK.

The more permanent solutions https://github.com/NixOS/nixpkgs/pull/563250, https://github.com/NixOS/nixpkgs/pull/271037 seem to be far from landing, so I'm happy to add this for now.
