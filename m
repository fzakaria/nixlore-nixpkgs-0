From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Hangs with all plugins failing to load on nixpkgs unstable
Date: Mon, 13 Apr 2026 11:12:06 +0000
Message-ID: <506354.c4235933293@nixpkgs.nixlore.dev>
In-Reply-To: <506354@nixpkgs.nixlore.dev>
References: <506354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506354#issuecomment-4235933293
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue after updating NixOS from 25.11.8478.bcd464ccd2a1 to 25.11.9067.54170c54449e (stable). Logseq takes 59 seconds before the GUI appears, will all pluging fail to load.

```
[davidak@gaming:~]$ logseq
(rsapi) init loggers
(node:3880) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
12:34:02.989 › Logseq App(0.10.15) Starting... 
12:34:02.992 › restore proxy settings {:type "system"}
12:34:02.993 › set proxy to {:type "system"}
[2026-04-13 12:34:03.063] [MANGOHUD] [error] [overlay_params.cpp:151] Unrecognized key: 'none'
[2026-04-13 12:34:03.079] [MANGOHUD] [info] [gpu.cpp:89] Set renderD128 as active GPU (driver=nvidia id=10de:2786 pci_dev=0000:01:00.0)
(node:3880) [DEP0176] DeprecationWarning: fs.W_OK is deprecated, use fs.constants.W_OK instead
12:35:01.472 › :electron.handler/watch-dir {:path "/home/davidak/.logseq/config"}
12:35:01.624 › :electron.handler/unwatch-dir {:path "/home/davidak/info/notes-logseq"}
12:35:01.624 › :electron.handler/watch-dir {:path "/home/davidak/info/notes-logseq"}
```

I had to allow insecure `electron-27` in the past to be able to use logseq, so it might be the best option to use `electron_39`. It's the responsibility of upstream to update the compatibility.

## Workaround

```
  environment.systemPackages = with pkgs; [
    #logseq
    (logseq.override { electron = electron_39; })
  ];
```
