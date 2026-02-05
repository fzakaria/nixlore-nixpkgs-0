From: "SimonYde" <SimonYde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/collabora-online: Can't add WOPI proof key pair
Date: Thu, 05 Feb 2026 23:08:40 +0000
Message-ID: <459596.c3856910059@nixpkgs.nixlore.dev>
In-Reply-To: <459596@nixpkgs.nixlore.dev>
References: <459596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459596#issuecomment-3856910059
X-GitHub-Login: SimonYde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reimplementing the service to use `--config-dir` and generating the keys for the service in the specified config directory. I did not manage to get it working however. Someone with more experience writing systemd units or working with collabora might know how to fix this.
Here are the logs resulting from specifying the state directory `/var/lib/cool` the `--config-dir` and copying `coolwsd.xml` into it:
```
systemd[1]: coolwsd.service: Failed with result 'exit-code'.
systemd[1]: coolwsd.service: Main process exited, code=exited, status=70/SOFTWARE
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.933098 +0100 [ coolwsd ] DBG  ~SocketPoll[this 0x5614c82f0d40, thread[name admin, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:324
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.933094 +0100 [ coolwsd ] INF  AdminModel dtor.| wsd/AdminModel.cpp:210
coolwsd[2385828]: | wsd/AdminModel.cpp:209
coolwsd[2385828]: { "documents" : [], "expiredDocuments" : []}
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.933090 +0100 [ coolwsd ] TRC  History:
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.933085 +0100 [ coolwsd ] INF  ~Admin dtor.| wsd/Admin.cpp:602
coolwsd[2385828]: File not found: /nix/store/bxklqqph1ri1ig0px5w32j48lm36cc5d-collabora-online-24.04.13-2/bin/discovery.xml
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931790 +0100 [ coolwsd ] DBG  ~SocketPoll[this 0x5614dd6a7390, thread[name websrv_poll, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:324
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931783 +0100 [ coolwsd ] DBG  ~SocketPoll[this 0x5614dd70e4f0, thread[name prisoner_poll, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:324
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931775 +0100 [ coolwsd ] DBG  ~SocketPoll[this 0x5614dd9101d0, thread[name accept_poll, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:324
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931771 +0100 [ coolwsd ] FTL  Exception: File not found| wsd/COOLWSD.cpp:4086
coolwsd[2385828]: Exception: File not found
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931751 +0100 [ coolwsd ] DBG  ~SocketPoll[this 0x7ffcc0df1670, thread[name remoteconfig_poll, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:324
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931647 +0100 [ coolwsd ] DBG  Processing discovery.xml from /nix/store/bxklqqph1ri1ig0px5w32j48lm36cc5d-collabora-online-24.04.13-2/bin//discovery.xml| wsd/ClientRequestDispatcher.cpp:2305
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931621 +0100 [ coolwsd ] DBG  Initializing DelaySocket with 0ms.| wsd/COOLWSD.cpp:3633
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931618 +0100 [ coolwsd ] DBG  FileServerRoot: /nix/store/bxklqqph1ri1ig0px5w32j48lm36cc5d-collabora-online-24.04.13-2/bin/| wsd/COOLWSD.cpp:3631
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931610 +0100 [ coolwsd ] INF  Locale is set to C.UTF-8| wsd/COOLWSD.cpp:3612
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931569 +0100 [ coolwsd ] INF  Remote configuration is not specified in coolwsd.xml| wsd/RemoteConfig.cpp:43
coolwsd[2385828]: wsd-2385828-2385828 2026-02-05 23:22:51.931547 +0100 [ coolwsd ] DBG  New SocketPoll[this 0x7ffcc0df1670, thread[name remoteconfig_poll, id[owner 0x7f0f8929e8c0, caller 0x7f0f8929e8c0]]]| net/Socket.cpp:316
```
