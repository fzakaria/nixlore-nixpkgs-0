From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Tue, 05 Aug 2025 13:57:43 +0000
Message-ID: <430883.c3155355039@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3155355039
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did reproduce it failing in the initrd with `boot.systemd.initrd.enable = true`

I do not have systemd initrd enabled as you can see in [my configuration](https://github.com/JohnRTitor/nix-conf/tree/bec85908082ccb95f2217cfbc5324af8717099f5).
```
❯  rga initrd
system/hardware/hardware-configuration.nix
  boot.initrd.availableKernelModules = [
  boot.initrd.kernelModules = [ "dm-snapshot" ];

system/hardware/graphics.nix
    hardware.amdgpu.initrd.enable = true; # Load AMDGPU kernel driver at initrd stage 1
```
The log without systemd initrd is the same:
```
× systemd-vconsole-setup.service - Virtual Console Setup
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Tue 2025-08-05 19:21:21 IST; 5min ago
 Invocation: 0dabf9443dc547aa90605d649ef3d62f
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
    Process: 891 ExecStart=/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd-vconsole-setup (code=exited, status=1/FAILURE)
   Main PID: 891 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 148.6M read, 0B written
   Mem peak: 8.6M
        CPU: 135ms

Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[891]: /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/bin/setfont failed with exit status 66.
Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[995]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[995]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/share/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[995]: loadkeys: Unable to open file: us: No such file or directory
Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[891]: /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/bin/loadkeys failed with exit status 1.
Aug 05 19:21:21 Ainz-NIX systemd-vconsole-setup[891]: Setting source virtual console failed, ignoring remaining ones.
Aug 05 19:21:21 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 05 19:21:21 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 05 19:21:21 Ainz-NIX systemd[1]: Failed to start Virtual Console Setup.
Aug 05 19:21:21 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Consumed 135ms CPU time, 8.6M memory peak, 148.6M read from disk.
```
