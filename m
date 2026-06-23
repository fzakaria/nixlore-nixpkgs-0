From: "JaccoVE" <JaccoVE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut: Fails to launch
Date: Tue, 23 Jun 2026 07:27:08 +0000
Message-ID: <533958.c4776771653@nixpkgs.nixlore.dev>
In-Reply-To: <533958@nixpkgs.nixlore.dev>
References: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958#issuecomment-4776771653
X-GitHub-Login: JaccoVE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of ChatGPT I tried to start Shotcut in several different ways:

```
QT_QPA_PLATFORM=xcb shotcut
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
ERROR: something wrong with flag 'timestamp_in_logfile_name' in file '/build/source/src/flags.cc'.  One possibility: file '/build/source/src/flags.cc' is being linked both statically and dynamically into this executable.

[jacco@nixos:~]$ QT_OPENGL=software QT_QPA_PLATFORM=xcb shotcut
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
ERROR: something wrong with flag 'timestamp_in_logfile_name' in file '/build/source/src/flags.cc'.  One possibility: file '/build/source/src/flags.cc' is being linked both statically and dynamically into this executable.

[jacco@nixos:~]$ QT_QUICK_BACKEND=software shotcut
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
ERROR: something wrong with flag 'timestamp_in_logfile_name' in file '/build/source/src/flags.cc'.  One possibility: file '/build/source/src/flags.cc' is being linked both statically and dynamically into this executable.

[jacco@nixos:~]$ MLT_MOVIT_PRODUCER=0 shotcut
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
ERROR: something wrong with flag 'timestamp_in_logfile_name' in file '/build/source/src/flags.cc'.  One possibility: file '/build/source/src/flags.cc' is being linked both statically and dynamically into this executable.

[jacco@nixos:~]$ MLT_NO_VIDEO=1 shotcut
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
ERROR: something wrong with flag 'timestamp_in_logfile_name' in file '/build/source/src/flags.cc'.  One possibility: file '/build/source/src/flags.cc' is being linked both statically and dynamically into this executable.
```

I'm not sure whether the above env overrides are valid and whether they can be a workaround, but they didn't work for me.

Regarding the Nvidia drivers, this is what I have in my configuration.nix:

```
services.xserver.videoDrivers = [ "displaylink" "modesetting" "nvidia" ];
hardware.nvidia = {
    modesetting.enable = true;
    open = false;
};
hardware.graphics.enable = true;
```

nvidia-smi works and another application (llama-server) does seem to work with my current Nvidia driver version. In the end I installed Flatpak and used this to install Shotcut which does seem to work.
