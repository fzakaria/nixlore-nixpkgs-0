From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 07 Aug 2025 06:22:34 +0000
Message-ID: <430883.c3162667555@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3162667555
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did more testing.

```
× systemd-vconsole-setup.service - Virtual Console Setup
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2025-08-07 11:49:55 IST; 44s ago
 Invocation: ad6e05b925634d3f821c3dfc46ec366a
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
    Process: 1048 ExecStart=/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd-vconsole-setup (code=exited, status=1/FAILURE)
   Main PID: 1048 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 48.6M read, 0B written
   Mem peak: 4.8M
        CPU: 43ms

Aug 07 11:49:55 Ainz-NIX systemd[1]: Starting Virtual Console Setup...
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/share/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: loadkeys: Unable to open file: us: No such file or directory
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1048]: /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/bin/loadkeys failed with exit status 1.
Aug 07 11:49:55 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 07 11:49:55 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 07 11:49:55 Ainz-NIX systemd[1]: Failed to start Virtual Console Setup.
Aug 07 11:49:55 Ainz-NIX systemd[1]: systemd-vconsole-setup.service: Consumed 43ms CPU time, 4.8M memory peak, 48.6M read from disk.
```

still happens if I entirely delete my console font config:

```nix
  console.earlySetup = true;
  # Console fonts
  console = {
    font = "ter-124b";
    keyMap = "us";
    packages = with pkgs; [
      terminus_font
    ];
  };
