From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Appears as "electron" After Launch
Date: Wed, 01 Apr 2026 00:47:24 +0000
Message-ID: <505078.c4166647810@nixpkgs.nixlore.dev>
In-Reply-To: <505078@nixpkgs.nixlore.dev>
References: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078#issuecomment-4166647810
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging into this; there was a [PR](https://github.com/electron/electron/pull/49988) in Electron that changed how WM classes are defined. It got [merged into v41](https://github.com/electron/electron/releases/tag/v41.0.0) 3 weeks ago, which the current Obsidian package is using. Specifically, [this commit](https://github.com/electron/electron/pull/49988/commits/eefeaa7e17d90e23d2365a7e54c16a845062c7d1) uses the exec path when `desktopName` in the `package.json` is not set; to confirm this, I copied out the relevant Electron files and renamed the base binary to `obsidian`, which made the class update as expected. Unfortunately the wrapper being named `obsidian` does not propagate through.

In theory. all the Obsidian devs would have to do to fix this is update the `desktopName` to be `obsidian`. Not sure if there's a good intermediate fix; #505407 works for desktop files but not when Obsidian is launched from the CLI.
