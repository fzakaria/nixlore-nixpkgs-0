From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Thu, 19 Feb 2026 15:24:02 +0000
Message-ID: <491217.c3927966990@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3927966990
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out that it wasn't necessary to remove the `with no-log`: the output from `log stream` is the same either way, which means you can conveniently just stream the sandbox logs while rebuilding. Here are the logs, in which you can see the 90s delay between the final two messages. I don't know if it's very helpful though!
```
2026-02-19 15:18:06.598 E  kernel[0:31e438] (Sandbox) Sandbox: dotnet(55017) deny(1) network-bind /private/tmp/nix-shell.mxSzhd/dotnet-diagnostic-55017-1771514286-socket
2026-02-19 15:18:06.624 E  kernel[0:31dcb6] (Sandbox) Sandbox: dotnet(55017) deny(1) mach-lookup com.apple.system.notification_center
2026-02-19 15:18:06.683 E  kernel[0:31dd40] (Sandbox) Sandbox: dotnet(55017) deny(1) mach-lookup com.apple.logd
2026-02-19 15:18:06.683 E  kernel[0:31dd40] (Sandbox) Sandbox: dotnet(55017) deny(1) mach-lookup com.apple.diagnosticd
2026-02-19 15:18:06.884 E  kernel[0:31e44b] (Sandbox) Sandbox: dotnet(55018) deny(1) network-bind /private/tmp/nix-shell.mxSzhd/dotnet-diagnostic-55018-1771514286-socket
2026-02-19 15:18:06.996 E  kernel[0:31e45d] (Sandbox) Sandbox: dotnet(55019) deny(1) network-bind /private/tmp/nix-shell.mxSzhd/dotnet-diagnostic-55019-1771514286-socket
2026-02-19 15:18:07.037 E  kernel[0:31e45d] (Sandbox) Sandbox: dotnet(55019) deny(1) network-outbound remote:*:60739
2026-02-19 15:19:37.146 E  kernel[0:31e723] (Sandbox) Sandbox: dotnet(55018) deny(1) mach-lookup com.apple.system.notification_center
```
