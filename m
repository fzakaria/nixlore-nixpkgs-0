From: "NamitBhutani" <NamitBhutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: warp-taskbar not working (cannot open display)
Date: Mon, 18 Aug 2025 15:06:31 +0000
Message-ID: <429481.c3197314460@nixpkgs.nixlore.dev>
In-Reply-To: <429481@nixpkgs.nixlore.dev>
References: <429481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429481#issuecomment-3197314460
X-GitHub-Login: NamitBhutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg Ig my issue is a bit different from 0xDracula's, I have  
```
services = {
    cloudflare-warp.enable = true;
  };
```
In my config, and I get this 
```
journalctl --user -u warp-taskbar -f
Aug 19 02:02:37 nixos systemd[2205]: Started Cloudflare Zero Trust Client Taskbar.
Aug 19 02:02:37 nixos warp-taskbar[2540]: 2025-08-18T20:32:37.382Z  INFO ThreadId(01) warp_taskbar::linux: App started
Aug 19 02:02:37 nixos warp-taskbar[2540]: 2025-08-18T20:32:37.382Z ERROR ThreadId(01) warp_taskbar::ipc: IPC error - sleeping and re-trying err=Os { code: 2, kind: NotFound, message: "No such file or directory" }
Aug 19 02:02:37 nixos warp-taskbar[2540]: cannot open display: :0
Aug 19 02:02:37 nixos systemd[2205]: warp-taskbar.service: Main process exited, code=exited, status=1/FAILURE
Aug 19 02:02:37 nixos systemd[2205]: warp-taskbar.service: Failed with result 'exit-code'.
Aug 19 02:02:37 nixos systemd[2205]: warp-taskbar.service: Scheduled restart job, restart counter is at 5.
Aug 19 02:02:37 nixos systemd[2205]: warp-taskbar.service: Start request repeated too quickly.
Aug 19 02:02:37 nixos systemd[2205]: warp-taskbar.service: Failed with result 'exit-code'.
Aug 19 02:02:37 nixos systemd[2205]: Failed to start Cloudflare Zero Trust Client Taskbar.
```
warp-cli works fine, also if I enable warp-taskbar after restarting, it works fine, What do you think is going wrong?
