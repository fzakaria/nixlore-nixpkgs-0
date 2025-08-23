From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 01.10.02.76 -> 02.02.00.85
Date: Sat, 23 Aug 2025 20:50:46 +0000
Message-ID: <427468.c3217404617@nixpkgs.nixlore.dev>
In-Reply-To: <427468@nixpkgs.nixlore.dev>
References: <427468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427468#issuecomment-3217404617
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok actually managed to compile by setting nix --cores to less than default.
The app compiles, by default still has the no preview issue.
I managed to get the 3D view working by running with GBM_BACKEND=dri
Then it seems to work, but now there's issues with logging in.
Whenever browser login is invoked this error pops up in the log:
```
** (bambu-studio:9503): CRITICAL **: 21:40:14.302: Cannot register URI scheme wxfs more than once

** (bambu-studio:9503): CRITICAL **: 21:40:14.302: Cannot register URI scheme memory more than once
Error: Failed to open Wayland display, fallback to X11. WAYLAND_DISPLAY='wayland-0' DISPLAY=':0'
```
when I try to log in with email + password the app crashes after entering the verification code with:
```
free(): invalid pointer
```
same thing happens when closing the app

and also when opening a project:
```
MESA: error: zink: couldn't allocate memory: heap=3 size=2097152
MESA: error: zink: couldn't allocate memory: heap=3 size=31507072
MESA: error: zink: couldn't allocate memory: heap=3 size=5251200
MESA: error: zink: couldn't allocate memory: heap=3 size=28290432
MESA: error: zink: couldn't allocate memory: heap=3 size=4715072
MESA: error: zink: couldn't allocate memory: heap=3 size=30837184
MESA: error: zink: couldn't allocate memory: heap=3 size=5139584
MESA: error: zink: couldn't allocate memory: heap=3 size=31859456
MESA: error: zink: couldn't allocate memory: heap=3 size=5309952
MESA: error: zink: couldn't allocate memory: heap=3 size=27017280
MESA: error: zink: couldn't allocate memory: heap=3 size=4502912
MESA: error: zink: couldn't allocate memory: heap=3 size=36444544
MESA: error: zink: couldn't allocate memory: heap=3 size=6074112
MESA: error: zink: couldn't allocate memory: heap=3 size=44686080
MESA: error: zink: couldn't allocate memory: heap=3 size=7447680
MESA: error: zink: couldn't allocate memory: heap=3 size=41784640
MESA: error: zink: couldn't allocate memory: heap=3 size=6964160
MESA: error: zink: couldn't allocate memory: heap=3 size=9549824
MESA: error: zink: couldn't allocate memory: heap=3 size=1591680
MESA: error: zink: couldn't allocate memory: heap=3 size=18228288
MESA: error: zink: couldn't allocate memory: heap=3 size=3038080
MESA: error: zink: couldn't allocate memory: heap=3 size=16009344
MESA: error: zink: couldn't allocate memory: heap=3 size=2668224
MESA: error: zink: couldn't allocate memory: heap=3 size=14571648
MESA: error: zink: couldn't allocate memory: heap=3 size=2428608
MESA: error: zink: couldn't allocate memory: heap=3 size=22198912
MESA: error: zink: couldn't allocate memory: heap=3 size=3699840
MESA: error: zink: couldn't allocate memory: heap=3 size=37490688
MESA: error: zink: couldn't allocate memory: heap=3 size=6248448
MESA: error: zink: couldn't allocate memory: heap=3 size=2097152
MESA: error: zink: couldn't allocate memory: heap=3 size=2097152
```
although the project opens fine.
Don't see any issues with the network plugin, but cant test out until logging in is possible
