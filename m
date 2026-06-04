From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Thu, 04 Jun 2026 07:30:02 +0000
Message-ID: <526277.c4619980210@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4619980210
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I started off with a bash script, but it didn't seem to be getting wrapped. I assumed the hook was only wrapping binary executables? 

Edit: looks like that's intentional: https://github.com/NixOS/nixpkgs/blob/4346a1cb8f1873c3bf970a0733294bb16637dcb8/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L92-L93

### EDIT

> FWIW you can avoid the C compile dance by just explicitly doing `wrapQtApp` on a bash script or whatever.

That's true, although my goal with the runtime test was to exercise the normal `nativeBuildInputs = [ wrapQtAppsHook ]` workflow end-to-end, rather than `wrapQtApp` in isolation.

I think the C compiled fixture is a reasonable trade-off here, as the hook's main entrypoint filters for ELF binaries.
