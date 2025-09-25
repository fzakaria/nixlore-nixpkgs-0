From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Thu, 25 Sep 2025 07:06:59 +0000
Message-ID: <440756.c3332477714@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3332477714
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick answer! I am sorry too, but I can't reproduce your working version. Maybe I am doing something wrong?

> I'm very sorry, but I can't reproduce this on the latest `nixos-unstable` or `master` (`554be6495561ff07b6c724047bdd7e0716aa7b46` or `fc11cb1a0136221a42db5a7911d5851401b160fd`).
> 
> I used the following commands (note the `NIX_PATH=` and the `-I nixpkgs=./.`, so that `nix-shell` actually uses the checkout in the current directory and not the `nixpkgs` from your channels)
> 
> ```
> git switch nixos-unstable
> git pull
> NIX_PATH= nix-shell -I nixpkgs=./. -p 'manim-slides' --impure
> manim-slides render example.py
> ```

I have checked out the same version of nixpkgs, commit `554be6495561ff07b6c724047bdd7e0716aa7b46`, and used the same commands as you have. Great, the `manim-slides render` now works! But this was also what was the behavior I was able to reproduce before the patch.

However, running `manim-slides present` still does not work. It opens a black window, and prints the following messages on the console:
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
No QtMultimedia backends found. Only QMediaDevices, QAudioDevice, QSoundEffect, QAudioSink, and QAudioSource are available.
Failed to create QVideoSink "Not available"
Failed to initialize QMediaPlayer "Not available"
Failed to create QVideoSink "Not available"
Failed to create QVideoSink "Not available"
Failed to initialize QMediaPlayer "Not available"
```

> I'm however not able to contribute a test like this in the foreseeable future, due to time constraints.

Understandably so. Do you maybe have a pointer to a resource I could use, to learn how to write integration tests to make sure the packages are working at some basic level?
