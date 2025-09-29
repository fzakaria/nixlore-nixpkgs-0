From: "slendidev" <slendidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wivrn: Bad user service file generated
Date: Mon, 29 Sep 2025 16:13:36 +0000
Message-ID: <447205.c3347880127@nixpkgs.nixlore.dev>
In-Reply-To: <447205@nixpkgs.nixlore.dev>
References: <447205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447205#issuecomment-3347880127
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you share the contents of `/etc/systemd/user/wivrn.service`? I am unable to replicate

Here you go:
```
❯ cat /etc/systemd/user/wivrn.service
[Unit]
Description=WiVRn XR runtime service
X-Restart-Triggers=/nix/store/8m5i208n562p44kqs6yrs75mmr6kfd3h-X-Restart-Triggers-wivrn

[Service]
Environment="IPC_EXIT_ON_DISCONNECT=off"
Environment="LOCALE_ARCHIVE=/nix/store/1whlvzw9a9sj21a7b9zv12xqja6lf54k-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/f5li72nsj68m63v011x1vcxy0zbbj8lv-steam-1.0.0.84/bin:/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin:/nix/store/l964krgbp613d5jxga2vy5qdssj7zfzj-findutils-4.10.0/bin:/nix/store/vlckk0vnmawq9wwh7ndkrwxlpv4h29yh-gnugrep-3.12/bin:/nix/store/pmhkmqy0vxk47r6ndh0azybhf6gs6k25-gnused-4.9/bin:/nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/bin:/nix/store/f5li72nsj68m63v011x1vcxy0zbbj8lv-steam-1.0.0.84/sbin:/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/sbin:/nix/store/l964krgbp613d5jxga2vy5qdssj7zfzj-findutils-4.10.0/sbin:/nix/store/vlckk0vnmawq9wwh7ndkrwxlpv4h29yh-gnugrep-3.12/sbin:/nix/store/pmhkmqy0vxk47r6ndh0azybhf6gs6k25-gnused-4.9/sbin:/nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/sbin"
Environment="TZDIR=/nix/store/795l5yj7fa6wqdkknhgja1n46y441qyp-tzdata-2025b/share/zoneinfo"
Environment="XRT_COMPOSITOR_LOG=debug"
Environment="XRT_PRINT_OPTIONS=on"
AmbientCapabilities=CAP_SYS_NICE
CapabilityBoundingSet=CAP_SYS_NICE
ExecStart=/nix/store/f4qangcw081r1pqkn90hpx69a9n3ja9g-wivrn-25.9/bin/wivrn-server --systemd -f /nix/store/kpi7b92bcqbwnyw58jmq5pb37513q5cd-config.json
LockPersonality=true
NoNewPrivileges=true
PrivateTmp=true
ProtectClock=true
ProtectControlGroups=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=invisible
ProtectSystem=strict
RemoveIPC=true
RestrictNamespaces=true
RestrictSUIDSGID=true

[Install]
WantedBy=default.target
```

> I noticed that you used the "nv1" codec. This is not a valid config option, did you mean av1?

Yeah I corrected that, thanks.
