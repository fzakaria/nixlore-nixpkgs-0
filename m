From: "chandrapola" <chandrapola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: fails to save / open file dialog
Date: Wed, 12 Nov 2025 15:18:36 +0000
Message-ID: <456710.c3522472237@nixpkgs.nixlore.dev>
In-Reply-To: <456710@nixpkgs.nixlore.dev>
References: <456710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456710#issuecomment-3522472237
X-GitHub-Login: chandrapola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here --  

Logs after running `sudo simple-scan -d` 

```
[+0.00s] DEBUG: simple-scan.vala:2016: Starting simple-scan 48.1, PID=414472
Loading simple Config module ...
Creating backend ...
Loading socket FrontEnd module ...
Starting SCIM as daemon ...
Loading socket Config module ...
Creating backend ...
Loading x11 FrontEnd module ...
Failed to load x11 FrontEnd module.
[+0.49s] DEBUG: error: XDG_RUNTIME_DIR is invalid or not set in the environment.

[+0.66s] DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
[+1.16s] DEBUG: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
[+1.16s] DEBUG: Using style /org/gnome/Adwaita/styles/default-light-yaru-default.css
[+1.38s] DEBUG: app-window.vala:1449: Loading state from /root/.config/simple-scan/state
[+1.38s] DEBUG: app-window.vala:1428: Restoring window to 1982x1048 pixels
[+1.38s] DEBUG: app-window.vala:1432: Restoring window to maximized
[+1.52s] DEBUG: scanner.vala:1619: sane_init () -> SANE_STATUS_GOOD
[+1.52s] DEBUG: scanner.vala:1625: SANE version 1.2.1
[+1.52s] DEBUG: scanner.vala:1686: Requesting redetection of scan devices
[+1.52s] DEBUG: scanner.vala:863: Processing request
[+4.14s] DEBUG: autosave-manager.vala:70: Loading autosave information
[+4.14s] DEBUG: autosave-manager.vala:273: Waiting to autosave...
[+4.15s] DEBUG: autosave-manager.vala:89: Loading automatically saved page page-0
[+4.24s] DEBUG: autosave-manager.vala:89: Loading automatically saved page page-1
[+4.32s] DEBUG: autosave-manager.vala:295: Autosaving book information
[+4.32s] DEBUG: autosave-manager.vala:312: Autosaving page page-0
[+4.32s] DEBUG: autosave-manager.vala:312: Autosaving page page-1
[+6.42s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+6.43s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+6.43s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+6.43s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+7.75s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+7.75s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+7.75s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+7.75s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+7.75s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+17.68s] DEBUG: scanner.vala:348: sane_get_devices () -> SANE_STATUS_GOOD
[+17.68s] DEBUG: scanner.vala:374: Device: name="airscan:e1:Canon MF650C Series" vendor="eSCL" model="Canon MF650C Series" type="ip=192.168.1.67"
[+72.34s] WARNING: app-window.vala:472: Failed to open save dialog: Dismissed by user
[+72.35s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
[+72.35s] CRITICAL: gtk_box_remove: assertion 'GTK_IS_BOX (box)' failed
```

Linux System details --   

```
6.17.0-6-generic #6-Ubuntu SMP PREEMPT_DYNAMIC Tue Oct  7 13:34:17 UTC 2025 x86_64 GNU/Linux
Icon name: computer-laptop
         Chassis: laptop 💻
      Machine ID: 3094bc372dcd4de28ea94a34e5877294
         Boot ID: 37ee3a10b7044fc780cfdfa2940b6f48
    Product UUID: 45002140-4c78-e811-a4c3-1062e5c9c1e8
Operating System: Ubuntu 25.10                        
          Kernel: Linux 6.17.0-6-generic
    Architecture: x86-64
```

**I tried following to retrieve the files :**

The scanned files are getting saved in the following location on Autosave , but not sure how to retrieve or save them as PDF using other methods ( Just trying to see if there is a work around )  but getting lost with `xauth` errors as shown below

```
root@sudhachandra:~/.cache/simple-scan/autosaves# cd ~/.cache/simple-scan/autosaves
root@sudhachandra:~/.cache/simple-scan/autosaves# ls -l
total 62788
-rw-r--r-- 1 root root 32142600 Nov 12 09:56 2720835632.pixels
-rw-r--r-- 1 root root 32142600 Nov 12 09:56 2721209408.pixels
-rw-r--r-- 1 root root      506 Nov 12 09:59 autosave.book
root@sudhachandra:~/.cache/simple-scan/autosaves# 
root@sudhachandra:~/.cache/simple-scan/autosaves# sudo xdg-open 2720835632.pixels
No applications found for mimetype: application/octet-stream
.[422939:422939:1112/101747.207139:ERROR:content/browser/zygote_host/zygote_host_impl_linux.cc:101] Running as root without --no-sandbox is not supported. See https://crbug.com/638180.
Authorization required, but no authorization protocol specified
Error: cannot open display: :0

```
