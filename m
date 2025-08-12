From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 18:15:13 +0000
Message-ID: <431307.c3180469613@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3180469613
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you everyone for pointing out what was overlooked.

@SuperSandro2000 @MarcelCoding Regarding the GNOME/GTK issue, given the changes in build in v13 of Flameshot, wrapping the old way led to errors; particularly, on MacOS that caused duplication issues. Still, after a bit of digging, I have found that setting `dontWrapQtApps` is redundant, as indicated [here](https://github.com/NixOS/nixpkgs/blob/c1e745e094cee30b313d43e26a53df85fc8cf2b5/doc/languages-frameworks/qt.section.md); including `wrapQtAppsHook` as a native build input will cover what is necessary for Wayland, and it's already included in the package.
I did not get any errors when running the binary on Niri and (after installing for testing) GNOME either (for reference, I am on the unstable channel). 

As for the copy-pasting problem, that is an upstream issue: https://bugs.kde.org/show_bug.cgi?id=508069
I wonder if it is also tied to Flameshot crashing if you screenshot via clicking the tray icon the second time (_iff_ the first one screenshot placed something in the clipbaord). Either way, it's up to waiting for the resolution, then testing again.

Finally, regarding the missing icons on Darwin. @gepbird  
That, I have no clue currently; What is suspicious is that I don't see `qtsvg` among other libraries in the framework despite it being included. I have tried to pass it via `propagatedBuildInputs`, but to no avail. I'll take the next few days to look through build of Flameshot again to see if I missed some macOS quirks, then update all commits also based on the reviews.
