From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak applications crash if running while system rebuilds
Date: Tue, 19 May 2026 18:53:28 +0000
Message-ID: <522028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522028
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run `nixos-rebuild` on my system, while a flatpak application (Brave for example) is running this application will crash:

```bash
           PID: 4465 (brave)
           UID: 1000 (sven)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Tue 2026-05-19 20:41:01 CEST (9min ago)
  Command Line: $'/app/brave/brave --disable-features=WebAssemblyTrapHandler,DesktopPWAsRunOnOsLogin --no-default-browser-check'
    Executable: /app/brave/brave
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-flatpak-com.brave.Browser-2483521587.scope
          Unit: user@1000.service
     User Unit: app-flatpak-com.brave.Browser-2483521587.scope
         Slice: user-1000.slice
     Owner UID: 1000 (sven)
       Boot ID: d640dc0b0100493798b36092bf1b8a11
    Machine ID: 7d12db41181442f0b3962c997cfecc69
      Hostname: Yon
       Storage: /var/lib/systemd/coredump/core.brave.1000.d640dc0b0100493798b36092bf1b8a11.4465.1779216061000000.zst (present)
  Size on Disk: 96M
       Message: Process 4465 (brave) of user 1000 dumped core.
                
                Module /usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so without build-id.
                Module /usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so
                Stack trace of thread 2:
                #0  0x000062e1c8d627ac n/a (/app/brave/brave + 0x75377ac)
                #1  0x000062e1c8d60637 n/a (/app/brave/brave + 0x7535637)
                #2  0x000062e1c8d6080a n/a (/app/brave/brave + 0x753580a)
                #3  0x000062e1c8d5029d n/a (/app/brave/brave + 0x752529d)
                #4  0x000062e1c8d4eba4 n/a (/app/brave/brave + 0x7523ba4)
                #5  0x000062e1c8d4e86d n/a (/app/brave/brave + 0x752386d)
                #6  0x000062e1c8d50fcf n/a (/app/brave/brave + 0x7525fcf)
                #7  0x000062e1c870eab5 n/a (/app/brave/brave + 0x6ee3ab5)
                #8  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522028
