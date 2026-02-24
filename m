From: "tommorris" <tommorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.jeepney installCheck fails on darwin: dbus-run-session / DBUS_LAUNCHD_SESSION_BUS_SOCKET
Date: Tue, 24 Feb 2026 23:08:10 +0000
Message-ID: <493775.c3955235993@nixpkgs.nixlore.dev>
In-Reply-To: <493775@nixpkgs.nixlore.dev>
References: <493775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493775#issuecomment-3955235993
X-GitHub-Login: tommorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar build fail today. The README.md for `yt-dlp` describes the purpose of the `secretstorage` optional dependency (which depends on jeepney and dbus) as follows:

> For `--cookies-from-browser` to access the **Gnome** keyring while decrypting cookies of **Chromium**-based browsers on **Linux**.

Given there's basically no reason a macOS user will need `secretstorage` to use `yt-dlp`, could we just exclude it from optional dependencies for builds on Darwin? If there *are* packages that need the whole jeepney and D-Bus stack on Darwin, those packages can run the tests (or break if there's an upstream issue) without affecting builds that won't use the dependency. (This is all dependent on there being a way to change this - I'm still too much of a Nix newbie and don't know...)
