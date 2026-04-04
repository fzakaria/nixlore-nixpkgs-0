From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brewtarget: fix wrapper for non-gnome environments, add ilkecan to maintainers
Date: Sat, 04 Apr 2026 14:16:23 +0000
Message-ID: <486616.c4187180331@nixpkgs.nixlore.dev>
In-Reply-To: <486616@nixpkgs.nixlore.dev>
References: <486616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486616#issuecomment-4187180331
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you are on a non-gnome environment; I am not sure if "non-gnome" is the correct phrase to refer to only/all the affected environments, so the current title might not be fully correct in that regard. I initially copied it from one of the PRs with a similar problem.

There seems to be a general problem affecting QT apps using GSettings, see: #495741. These problems are not strictly caused by mispackaging (i.e. the app won't crash on every environment), but not using `wrapGAppsHook3` makes the derivation depend on the running environment, which is the reason why these apps crash on some environments.

As for `brewtarget` (even `5.0.4`), I can still confirm that `wrapGAppsHook3` is necessary until a more general fix (like #271037) is applied, on my environment.
