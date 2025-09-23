From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Tue, 23 Sep 2025 01:36:51 +0000
Message-ID: <439591.c3322075922@nixpkgs.nixlore.dev>
In-Reply-To: <439591@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#issuecomment-3322075922
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building and testing it. It doesn't seem to be behaving correctly? Maybe it just doesn't want to play nice with xwayland?

Logs
```
[nix-shell:~/.cache/nixpkgs-review/pr-439591]$ ./results/lampghost-x86_64-linux/bin/lampghost
2025/09/23 03:32:11 ERRO Cannot initialize clipboard due to clipboard unavailable: Failed to initialize the X11 display, and the clipboard package
will not work properly. Install the following dependency may help:

    apt install -y libx11-dev

If the clipboard package is in an environment without a frame buffer,
such as a cloud server, it may also be necessary to install xvfb:

    apt install -y xvfb

and initialize a virtual frame buffer:

    Xvfb :99 -screen 0 1024x768x24 > /dev/null 2>&1 &
    export DISPLAY=:99.0

Then this package should be ready to use.
, clipboard related feature may not work!
2025/09/23 03:32:11 DEBU Initialized database at /home/h7x4/.lampghost_wails/lampghost.db

Overriding existing handler for signal 10. Set JSC_SIGNAL_FOR_GC if you want WebKit to use a different signal
2025/09/23 03:32:13 INFO [Controller] calling RivalInfoController.QueryMainUser
2025/09/23 03:32:13 ERRO [RivalController] returning err: queryMainUser
    service.(*RivalInfoService).QueryMainUser:github.com/Catizard/lampghost_wails/internal/service/rivalInfoService.go:461
query rival_info
    dispatcher.(*Dispatcher).ProcessMessage:github.com/wailsapp/wails/v2@v2.10.2/internal/frontend/dispatcher/dispatcher.go:60
    dispatcher.(*Dispatcher).processCallMessage:github.com/wailsapp/wails/v2@v2.10.2/internal/frontend/dispatcher/calls.go:45
    binding.(*BoundMethod).Call:github.com/wailsapp/wails/v2@v2.10.2/internal/binding/boundMethod.go:72
    reflect.Value.Call:reflect/value.go:365
    reflect.Value.call:reflect/value.go:581
    controller.(*RivalInfoController).QueryMainUser:github.com/Catizard/lampghost_wails/internal/controller/rivalInfoController.go:55
    service.(*RivalInfoService).QueryMainUser:github.com/Catizard/lampghost_wails/internal/service/rivalInfoService.go:461
    service.(*RivalInfoService).QueryMainUser:github.com/Catizard/lampghost_wails/internal/service/rivalInfoService.go:460
    service.queryMainUser:github.com/Catizard/lampghost_wails/internal/service/rivalInfoService.go:749
record not found
```
https://github.com/user-attachments/assets/04632392-f7ea-426e-8d99-c2c59a62a2ba
