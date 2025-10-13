From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: ups-killpower add logging, fix command permission
Date: Mon, 13 Oct 2025 18:22:25 +0000
Message-ID: <450541.c3398600129@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541#issuecomment-3398600129
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a bit tonight and reproduced the permission error:

```
upsdrvctl[63941]: Can't open /var/lib/nut/usbhid-ups-eaton3s: Permission denied
```

(Seen when running `ups-killpower.service`.)

However, the UPS still shut down correctly. Running `ups-killpower.service` with `upsdrvctl -u root shutdown` (like this PR) does fix that permission error (the above line doesn't appear). But it's a big hammer to fix what is really an ownership issue in `/var/lib/nut`:

```
$ sudo namei -l /var/lib/nut/usbhid-ups-eaton3s
f: /var/lib/nut/usbhid-ups-eaton3s
drwxr-xr-x root root    /
drwxr-xr-x root root    var
drwxr-xr-x root root    lib
drwxr-x--- root nutmon  nut
srw-rw---- root nogroup usbhid-ups-eaton3s
```

No file should be owned by "nogroup".

I also observed that `upsdrv.service` must be stopped before `ups-killpower.service`, or else this happens:

```
upsdrvctl[18123]: Can't claim USB device [0463:ffff]@0/0/0: Entity not found                                                                                                                  
upsdrvctl[18123]: upsnotify: notify about state 4 with libsystemd: was requested, but not running as a service unit now, will not spam more about it                                          
upsdrvctl[18123]: upsnotify: failed to notify about state 4: no notification tech defined, will not spam more about it                                                                        
upsdrvctl[18123]: Network UPS Tools - Generic HID driver 0.53 (2.8.2)                                                                                                                         
upsdrvctl[18123]: USB communication driver (libusb 1.0) 0.47                                                                                                                                  
upsdrvctl[18122]: Driver failed to start (exit status=1)                                                                                                                                      
upsdrvctl[18122]: Network UPS Tools - UPS driver controller 2.8.2                                                                                                                             
systemd[1]: ups-killpower.service: Main process exited, code=exited, status=1/FAILURE                                                                                                         
systemd[1]: ups-killpower.service: Failed with result 'exit-code'.                                                                                                                            
systemd[1]: Failed to start UPS Kill Power.```
```

`upsdrv.service` should already be stopped in the case of an emergency shutdown, but I just thought it was valuable info.

UPDATE: I should note that my testing was done by manually running `sudo systemctl start ups-killpower` on a system that wasn't powered by the UPS. So not exactly the same situation as what happens during self-shutdown due to low battery.
