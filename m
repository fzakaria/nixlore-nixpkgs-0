From: "TesseractCat" <TesseractCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Thu, 23 Apr 2026 22:07:27 +0000
Message-ID: <506626.c4308594511@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4308594511
X-GitHub-Login: TesseractCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed and tested on my Lenovo Yoga 9i 2-in-1, with the Intel Core Ultra 258V CPU, running on Linux 7.0.0. Seems to work, but it's hard to tell if it's having any effect.

Config:
```
  services.intel-lpmd = {
    enable = true;
    overrideDefaults = {
      PerformanceDef = -1;
      BalancedDef = 0;
      PowersaverDef = 1;
    };
  };
```

```
[tesseractcat@yoga-nixos:~/Desktop/Software/nix]$ sudo intel_lpmd_control STATUS
ON
```

I am still getting the errors mentioned above:
```
[tesseractcat@yoga-nixos:~/Desktop/Software/nix]$ sudo systemctl status intel_lpmd.service 
● intel_lpmd.service - Intel Linux Energy Optimizer (lpmd) Service
     Loaded: loaded (/etc/systemd/system/intel_lpmd.service; enabled; preset: ignored)
    Drop-In: /nix/store/m004m805csswk91bqhhxhsczam3dzcki-system-units/intel_lpmd.service.d
             └─overrides.conf
     Active: active (running) since Thu 2026-04-23 18:03:00 EDT; 2min 0s ago
 Invocation: b81954484c4c4995876416677d537d62
       Docs: man:intel_lpmd(8)
   Main PID: 23194 (intel_lpmd)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 5 (limit: 37863)
     Memory: 1.4M (peak: 2.5M)
        CPU: 137ms
     CGroup: /system.slice/intel_lpmd.service
             └─23194 /nix/store/mqsi18v5shax8n7frad8czp3k90w5bzp-intel-lpmd-0.1.0-unstable-2026-04-13/sbin/intel_lpmd --systemd --dbus-enable

Apr 23 18:03:00 yoga-nixos systemd[1]: Starting Intel Linux Energy Optimizer (lpmd) Service...
Apr 23 18:03:00 yoga-nixos intel_lpmd[23194]: Looking for config file /etc/intel_lpmd/intel_lpmd_config_F6_M189_T17.xml
Apr 23 18:03:00 yoga-nixos intel_lpmd[23194]: Looking for config file /etc/intel_lpmd/intel_lpmd_config_F6_M189.xml
Apr 23 18:03:00 yoga-nixos intel_lpmd[23194]: Open /sys/kernel/debug/x86/sched_itmt_enabled failed
Apr 23 18:03:00 yoga-nixos intel_lpmd[23194]: Open /proc/sys/kernel/sched_itmt_enabled failed
Apr 23 18:03:00 yoga-nixos systemd[1]: Started Intel Linux Energy Optimizer (lpmd) Service.
```

Thanks for the PR!
