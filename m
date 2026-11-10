From: "rennf93" <rennf93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] quickshell: 0.3.0 -> 0.3.1
Date: Tue, 10 Nov 2026 12:08:50 +0000
Message-ID: <560242.c6766912255@nixpkgs.nixlore.dev>
In-Reply-To: <560242@nixpkgs.nixlore.dev>
References: <560242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560242#issuecomment-6766912255
X-GitHub-Login: rennf93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, adding a data point here. I hit this exact bug with serpantinum on nixos-26.05 (quickshell 0.3.0)… its bar scripts call `quickshell -p FILE ipc …` in 15 places, and with -p before the subcommand 0.3.0 just starts a second shell instead of doing the IPC call. So every click on the bar spawned a whole new quickshell. I wrap the binary downstream and swap the args, which works but it's ugly.

I verified today that 0.3.2 from unstable accepts both orders (probe against a throwaway config, nothing running):

```
$ quickshell -p /tmp/probe/shell.qml ipc call nope nope
No running instances for "/tmp/probe/shell.qml"
```

Same command on 0.3.0 starts a new instance instead of answering.

So… since master already has the 0.3.1 -> 0.3.2 bump (424dfb050b, #571936), any chance this backport can just target 0.3.2 instead of 0.3.1? That's the one that fixes the arg parsing. Happy to test the branch build against serpantinum, or I can open the superseding backport myself if that's easier. Tho either way, getting this merged is very welcome.
