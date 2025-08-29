From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuned: ppd support is not enabled as expected
Date: Fri, 29 Aug 2025 16:36:57 +0000
Message-ID: <437649.c3237618717@nixpkgs.nixlore.dev>
In-Reply-To: <437649@nixpkgs.nixlore.dev>
References: <437649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437649#issuecomment-3237618717
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, this is actually on me for now posting the whole config. I had:
```nix
  services.tuned = {
    enable = true;
    settings.dynamic_tuning = true;
    ppdSettings.main.default = "powersave";
  };
```
This would build fine but the service would fail to start with:
```
× tuned-ppd.service - PPD-to-TuneD API Translation Daemon
     Loaded: loaded (/etc/systemd/system/tuned-ppd.service; enabled; preset: ignored)
    Drop-In: /nix/store/ksshia73db1g6f06632p0qzirg06r47n-system-units/tuned-ppd.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Fri 2025-08-29 12:29:04 EDT; 55s ago
 Invocation: e61cfe72332b47c0ad9a8aeb4a626264
    Process: 1819 ExecStart=/nix/store/q0anhi59caq51yk73z525hk7mkv3lq10-tuned-2.25.1/bin/tuned-ppd -l (code=exited, status=1/FAILURE)
   Main PID: 1819 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 16.7M
        CPU: 245ms

Aug 29 12:29:04 nixie tuned-ppd[1819]:                    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 29 12:29:04 nixie tuned-ppd[1819]:   File "/nix/store/q0anhi59caq51yk73z525hk7mkv3lq10-tuned-2.25.1/lib/python3.13/site-packages/tuned/ppd/config.py", line 47, in __init__
Aug 29 12:29:04 nixie tuned-ppd[1819]:     self.load_from_file(config_file)
Aug 29 12:29:04 nixie tuned-ppd[1819]:     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
Aug 29 12:29:04 nixie tuned-ppd[1819]:   File "/nix/store/q0anhi59caq51yk73z525hk7mkv3lq10-tuned-2.25.1/lib/python3.13/site-packages/tuned/ppd/config.py", line 118, in load_from_file
Aug 29 12:29:04 nixie tuned-ppd[1819]:     raise TunedException("Default profile '%s' missing in the profile mapping" % self._default_profile)
Aug 29 12:29:04 nixie tuned-ppd[1819]: tuned.exceptions.TunedException: Default profile 'powersave' missing in the profile mapping
Aug 29 12:29:04 nixie systemd[1]: tuned-ppd.service: Main process exited, code=exited, status=1/FAILURE
Aug 29 12:29:04 nixie systemd[1]: tuned-ppd.service: Failed with result 'exit-code'.
Aug 29 12:29:04 nixie systemd[1]: Failed to start PPD-to-TuneD API Translation Daemon.
```
If I do not set `ppdSettings.main.default` I am able to set the profile in KDE:

https://github.com/user-attachments/assets/e3a81c09-28c9-4583-92f3-36f22bbf479b
