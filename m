From: "MadCatterDev" <MadCatterDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.autosuspend: Sometimes inserts space between every character in ExternalCommand check
Date: Sun, 12 Apr 2026 19:36:41 +0000
Message-ID: <508029.c4232589445@nixpkgs.nixlore.dev>
In-Reply-To: <508029@nixpkgs.nixlore.dev>
References: <508029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508029#issuecomment-4232589445
X-GitHub-Login: MadCatterDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed that line to `command = "/home/ruby/.local/bin/caffeinecheck";` so it's just the path, and it worked for a little while. But now I'm getting this same error again without having changed that part of the config. It happens sometimes regardless of how I invoke the script.

```
Apr 12 14:29:20 nixos autosuspend[239706]:   File "/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/lib/python3.13/site-packages/autosuspend/checks/command.py", line 46, in check
Apr 12 14:29:20 nixos autosuspend[239706]:     raise_severe_if_command_not_found(error)
Apr 12 14:29:20 nixos autosuspend[239706]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
Apr 12 14:29:20 nixos autosuspend[239706]:   File "/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/lib/python3.13/site-packages/autosuspend/checks/command.py", line 19, in raise_severe_if_command_not_found
Apr 12 14:29:20 nixos autosuspend[239706]:     raise SevereCheckError(f"Command '{' '.join(error.cmd)}' does not exist")
Apr 12 14:29:20 nixos autosuspend[239706]: autosuspend.checks.SevereCheckError: Command '/ h o m e / r u b y / . l o c a l / b i n / c a f f e i n e c h e c k' does not exist
Apr 12 14:29:20 nixos systemd[1]: autosuspend.service: Main process exited, code=exited, status=1/FAILURE
Apr 12 14:29:20 nixos systemd[1]: autosuspend.service: Failed with result 'exit-code'.
Apr 12 14:29:20 nixos systemd[1]: autosuspend.service: Consumed 350ms CPU time, 44.8M memory peak, 15M read from disk.
```

As a workaround, I just tried rebuilding with the ExternalCommand check commented out, and then I rebuilt it again with it uncommented. For whatever reason, that worked.
