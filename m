From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixseparatedebuginfod2: no listen address was specified with --listen-address and systemd socket activation was not used
Date: Sat, 30 May 2026 18:02:51 +0000
Message-ID: <525775.c4583631395@nixpkgs.nixlore.dev>
In-Reply-To: <525775@nixpkgs.nixlore.dev>
References: <525775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525775#issuecomment-4583631395
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ systemctl status nixseparatedebuginfod2.service nixseparatedebuginfod2.socket
Unit nixseparatedebuginfod2.socket could not be found.
● nixseparatedebuginfod2.service
     Loaded: loaded (/etc/systemd/system/nixseparatedebuginfod2.service; enabled; preset: ignored)
     Active: active (running) since Sat 2026-05-30 10:50:11 PDT; 3min 34s ago
 Invocation: 2ad64d1003d14ecf8a04cdcbf1ce3019
   Main PID: 192243 (nixseparatedebu)
         IP: 0B in, 0B out
         IO: 6.9M read, 0B written
      Tasks: 9 (limit: 28466)
     Memory: 12.4M (peak: 14.2M)
        CPU: 207ms
     CGroup: /system.slice/nixseparatedebuginfod2.service
             └─192243 /nix/store/n5knzw708dhz4z2005f8xyfwpqqqag44-nixseparatedebuginfod2-1.0.1/bin/nixseparatedebuginfod2 --listen-address 12>

May 30 10:50:11 apple systemd[1]: Started nixseparatedebuginfod2.service.
```

EDIT: Wait what on earth...? Closing; must've been a freak thing that resolved itself on reboot.

```
❯ systemctl cat nixseparatedebuginfod2.service nixseparatedebuginfod2.socket | cat
No files found for nixseparatedebuginfod2.socket.
# /etc/systemd/system/nixseparatedebuginfod2.service -> /nix/store/flvripjmfinv2c1dph3fwf7sdqxmfsjr-unit-nixseparatedebuginfod2.service/nixseparatedebuginfod2.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/lh5ljhh7xn7p3yy8blh0kjk14kni0zb7-glibc-locales-2.42-61/lib/locale/locale-archive"
Environment="PATH=/nix/store/achfnj33jj51bkx34lls0414xs7pjbyb-nix-2.34.6/bin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/bin:/nix/store/achfnj33jj51bkx34lls0414xs7pjbyb-nix-2.34.6/sbin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/sbin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/sbin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/sbin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/sbin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/sbin"
Environment="TZDIR=/nix/store/cxjmhdbpy3bk12jc6lwpmcvlas76a7zm-tzdata-2026a/share/zoneinfo"
CacheDirectory=nixseparatedebuginfod2
CapabilityBoundingSet=
DynamicUser=true
ExecStart="/nix/store/n5knzw708dhz4z2005f8xyfwpqqqag44-nixseparatedebuginfod2-1.0.1/bin/nixseparatedebuginfod2" "--listen-address" "127.0.0.1:1949" "--expiration" "1d" "--substituter" "https://cache.nixos.org/"
LockPersonality=true
MemoryDenyWriteExecute=true
NoNewPrivileges=true
PrivateDevices=true
PrivateMounts=true
PrivateTmp=true
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=noaccess
ProtectSystem=strict
RemoveIPC=true
Restart=on-failure
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
SystemCallArchitectures=native
SystemCallFilter=@system-service
UMask=0077

[Install]
WantedBy=multi-user.target
```

I do have overlays for `termite` (to replace it with `emptyDirectory` so that `environment.enableAllTerminfo` stops being broken), `cosmic-launcher` and `xdg-desktop-portal-cosmic` to manually enable GPU acceleration, an overlay to try to build `python3XXPackages.paddle` and `python3XXPackages.safetensors` from source (which I forgot I had since the project that prompted me to do that got abandoned), and a few overlays that add a couple of my own programs. There are also the `comma`, `nix-index-database`, and `NUR` flake overlays.

I can confirm that the version of `nixseperatedebuginfod2` I am using is unmodified from stock nixpkgs, since it's cached by hydra:

```
❯ nix path-info --store https://cache.nixos.org /nix/store/n5knzw708dhz4z2005f8xyfwpqqqag44-nixseparatedebuginfod2-1.0.1
/nix/store/n5knzw708dhz4z2005f8xyfwpqqqag44-nixseparatedebuginfod2-1.0.1
```
