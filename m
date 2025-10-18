From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Application crashes when an image is received in the chat
Date: Sat, 18 Oct 2025 15:38:31 +0000
Message-ID: <452768.c3418593749@nixpkgs.nixlore.dev>
In-Reply-To: <452768@nixpkgs.nixlore.dev>
References: <452768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452768#issuecomment-3418593749
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this (VBox/NixOS-unstable/X11/Plasma6 and ../Xfce).

I didn't find any clues in strace output (with `--trace=%file,%process --follow-forks`), but the output is a lot and I'm not sure what to grep for.

Immediatelly before crashing, Zoom logs to stdout or stderr:

```
[2976:2976:1018/155535.980921:ERROR:services/on_device_model/ml/gpu_blocklist.cc:120] Unable to get gpu adapter
[1018/155535.982561:ERROR:services/on_device_model/public/cpp/service_client.cc:36] Unexpected on_device_model service disconnect: The device's GPU is not supported.
zoom was exited due to a handled signal: 11 
ZoomLauncher exit.
```

This motivated me to add `pkgs.mesa` (from NixOS option `config.hardware.graphics.package) to Zoom's FHS-env, to no avail.

According to `autoPatchelfHook`, all ELF files in our Zoom's package have all their dependencies satisfied.

At the moment, I'm out of ideas.
