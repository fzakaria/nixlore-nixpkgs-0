From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Thu, 01 Oct 2026 21:09:50 +0000
Message-ID: <567389.c5940628727@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-5940628727
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there's anything else I can do to check this, please lmk.

Back from NixCon now, on my workstation. Built the `/nixos/modules/installer/cd-dvd/installation-cd-minimal` ISO config on both this commit and the one before, and checked for differences. Found some remaining issues, fixed them. Ignoring the differences in `init` paths, the diff between the produced x86_64 pc+efi grub configs now only consists of whitespace stuff:

[grub.cfg.old.txt](https://github.com/user-attachments/files/32934994/grub.cfg.old.txt)
[grub.cfg.new.txt](https://github.com/user-attachments/files/32935002/grub.cfg.new.txt)

  diff grub.cfg.old grub.cfg.new
```
1d0
< 
42d40
< 
55,56d52
< 
< 
71c67
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf 
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf 
76d71
< 
78c73
<   set textmode=false
---
> set textmode=false
108d102
< 
120,123c114
< 
< 
< 
<   submenu "Copy ISO Files to RAM" --class copytoram {
---
> submenu "Copy ISO Files to RAM" --class copytoram {
154d144
< 
167d156
< 
172c161
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf copytoram
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf copytoram
211d199
< 
224d211
< 
229c216
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf nomodeset
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf nomodeset
268d254
< 
281d266
< 
286c271
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf debug
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf debug
325d309
< 
338d321
< 
343c326
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf systemd.mask=display-manager.service plymouth.enable=0
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf systemd.mask=display-manager.service plymouth.enable=0
382d364
< 
395d376
< 
400c381
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:1
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:1
439d419
< 
452d431
< 
457c436
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:2
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:2
496d474
< 
509d486
< 
514c491
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:3
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf fbcon=rotate:3
553d529
< 
566d541
< 
571c546
<   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/acxcn3f6z1va1yrkpw6s35v5rpsxadqi-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf console=ttyS0,115200n8
---
>   linux /boot//nix/store/wj7k7ng3vb1zfhs4k4wbv1l1sixk292f-linux-6.18.54/bzImage ${isoboot} init=/nix/store/gdi76adp5fqf0gpjr2plssz6lhbdvb8k-nixos-system-nixos-26.11.git.b2566f4f897a/init nohibernate root=fstab loglevel=4 lsm=landlock,yama,bpf console=ttyS0,115200n8
578d552
< 
580d553
< 
590d562
< 
594d565
< 
```
