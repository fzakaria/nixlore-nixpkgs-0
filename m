From: "paultristanwagner" <paultristanwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Thu, 29 Oct 2026 11:44:38 +0000
Message-ID: <578970.c6495754732@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6495754732
X-GitHub-Login: paultristanwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point (x86_64-linux, AMD GPU, Hyprland/Wayland, nixpkgs 08d3a97, obsidian 1.13.7): the same `app.asar` fails on nixpkgs `electron_43` 43.8.3 but starts cleanly on `electron_42` 42.11.18 and `electron_44` 44.9.3. With 43.8.3 it also starts cleanly once `~/.config/obsidian/{Cache,Code Cache,GPUCache}` are removed.

So this looks like 43.8.3 reusing V8 code-cache entries written by 43.7.x, rather than an Obsidian problem. Other Electron apps that persist a code cache across this bump may hit the same thing, which would make it an `electron_43` issue rather than an `obsidian` one. Would it make sense to reopen and ping the electron maintainers?

Workaround until then: `pkgs.obsidian.override { electron = pkgs.electron_44; }` (a different Electron version forces a fresh cache, so no manual cache wipe is needed).
