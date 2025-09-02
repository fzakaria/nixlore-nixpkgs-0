From: "DarkKronicle" <DarkKronicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quartus-prime-lite: Questa fails to launch on x86_64-linux
Date: Tue, 02 Sep 2025 18:00:04 +0000
Message-ID: <439664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439664
X-GitHub-Login: DarkKronicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When launching Questa within Quartus, the Questa process coredumps and is not properly launched. The most useful log line appears to be:

```
Cannot find a usable font
** Fatal: Read failure in vlm process (0,0)
```

### Steps to reproduce

1. Launch `quartus` with `QT_QPA_PLATFORM= quartus` (unset environment variable to force to run in X, without that it fails to run on wayland)
2. Ensure licensing is setup correctly for Questa
3. Open some project
4. Run Tools->Simulate->RTL
5. Output logs say successful, but coredump occurred

### Expected behaviour

Questa launches correctly and allows simulating.

### Screenshots

_No response_

### Relevant log output

```console
# logs from quartus

Info (23030): Evaluation of Tcl script /nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/quartus/common/tcl/internal/nativelink/qnativesim.tcl was successful
Info: Quartus Prime Shell was successful. 0 errors, 1 warning
    Info: Peak virtual memory: 473 megabytes
    Info: Processing ended: Tue Sep  2 11:47:09 2025
    Info: Elapsed time: 00:00:01
    Info: Total CPU time (on all processors): 00:00:00
Reading pref.tcl
Cannot find a usable font
** Fatal: Read failure in vlm process (0,0)

# ... coredump from journal

Sep 02 11:43:42 tabula systemd-coredump[472484]: [🡕] Process 472469 (vish) of user 1000 dumped core.                                                                                                                                                                    
                                                                                                                                                                                                                                                                        
                                                 Module /nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish without build-id.                                                                           
                                                 Module /nix/store/8qyxx02a1j0m5bjhc8ph5v25swfzc66d-libxdmcp-1.1.5/lib/libXdmcp.so.6.0.0 without build-id.                                                                                                              
                                                 Module /nix/store/if4djdvs3cg0rzgrr0yrjpk3d6bs1rmd-libxau-1.0.12/lib/libXau.so.6.0.0 without build-id.                                                                                                                 
                                                 Module /nix/store/l6bh3fvwh56ycmkm9sl9hraml34dhdc4-fontconfig-2.16.2-lib/lib/libfontconfig.so.1.15.0 without build-id.                                                                                                 
                                                 Module /nix/store/d8rcv7z36cyxn8w8hi5rmgxf8kbvnvf5-libXft-2.3.9/lib/libXft.so.2.3.9 without build-id.                                                                                                                  
                                                 Module /nix/store/3nn91cvljzhwfsskyp82snq98jial6kk-libxext-1.3.6/lib/libXext.so.6.4.0 without build-id.                                                                                                                
                                                 Module /nix/store/r59pxk0zds4ap8frp8af6f91aykzkhay-libx11-1.8.12/lib/libX11.so.6.4.0 without build-id.                                                                                                                 
                                                 Module /nix/store/g0qw7dbd2cmrlz2wbppjmbr75sjssgyd-expat-2.7.1/lib/libexpat.so.1.10.2 without build-id.                                                                                                                
                                                 Module /nix/store/h2m7aafjbyfb6sdpcwkv2c5z1w83lsp7-libudev0-shim-1/lib/libudev.so.0.0.9999 without build-id.                                                                                                           
                                                 Module libtkimgxpm1.4.9.so without build-id.                                                                                                                                                                           
                                                 Module libtkimgxbm1.4.9.so without build-id.                                                                                                                                                                           
                                                 Module libitk3.4.so without build-id.                                                                                                                                                                                  
                                                 Module libitcl3.4.so without build-id.                                                                                                                                                                                 
                                                 Module libtkimg1.4.9.so without build-id.                                                                                                                                                                              
                                                 Module libtkimgpixmap1.4.9.so without build-id.                                                                                                                                                                        
                                                 Module libbrotlicommon.so.1 without build-id.                                                                                                                                                                          
                                                 Module libcap.so.2 without build-id.                                                                                                                                                                                   
                                                 Module libbrotlidec.so.1 without build-id.                                                                                                                                                                             
                                                 Module libpng12.so.0 without build-id.                                                                                                                                                                                 
                                                 Module libbz2.so.1 without build-id.                                                                                                                                                                                   
                                                 Module libXrender.so.1 without build-id.                                                                                                                                                                               
                                                 Module libfreetype.so.6 without build-id.                                                                                                                                                                              
                                                 Stack trace of thread 472469:                                                                                                                                                                                          
                                                 #0  0x00007ffff7a9caac __pthread_kill_implementation (/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 + 0x9caac)                                                                               
                                                 #1  0x00007ffff7a4190e raise (/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 + 0x4190e)                                                                                                       
                                                 #2  0x00007ffff7a28942 abort (/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 + 0x28942)                                                                                                       
                                                 #3  0x0000000000a0008c Tcl_PanicVA (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x60008c)                                                    
                                                 #4  0x0000000000a0011c Tcl_Panic (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x60011c)                                                      
                                                 #5  0x0000000000906086 n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x506086)                                                            
                                                 #6  0x0000000000906859 n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x506859)                                                            
                                                 #7  0x0000000000906a3c n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x506a3c)                                                            
                                                 #8  0x000000000087f6c1 Tk_AllocFontFromObj (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x47f6c1)                                            
                                                 #9  0x000000000088014b n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x48014b)                                                            
                                                 #10 0x0000000000943fe6 TclNRRunCallbacks (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x543fe6)                                              
                                                 #11 0x00000000009456d1 n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x5456d1)                                                            
                                                 #12 0x0000000000945a36 Tcl_EvalEx (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x545a36)                                                     
                                                 #13 0x0000000000945a5d Tcl_Eval (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x545a5d)                                                       
                                                 #14 0x0000000000649055 n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x249055)                                                            
                                                 #15 0x000000000093fb8d TclInvokeStringCommand (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x53fb8d)                                         
                                                 #16 0x0000000000943fe6 TclNRRunCallbacks (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x543fe6)                                              
                                                 #17 0x00000000009456d1 n/a (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x5456d1)                                                            
                                                 #18 0x00000000009f0b9c Tcl_FSEvalFileEx (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x5f0b9c)                                               
                                                 #19 0x0000000000883f2d Tk_MainEx (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x483f2d)                                                      
                                                 #20 0x00000000006731a4 vish_inner_loop (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x2731a4)                                                
                                                 #21 0x000000000051c903 main (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x11c903)                                                           
                                                 #22 0x00007ffff7a2a4d8 __libc_start_call_main (/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 + 0x2a4d8)                                                                                      
                                                 #23 0x00007ffff7a2a59b __libc_start_main@@GLIBC_2.34 (/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 + 0x2a59b)                                                                               
                                                 #24 0x000000000051de87 _start (/nix/store/818mnmqnb8sphl9z1nsrcgmwmgy38f18-quartus-prime-lite-unwrapped-23.1std.1.993/questa_fse/linux_x86_64/vish + 0x11de87)                                                         
                                                 ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250827-fe6395c
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/darkkronicle/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/darkkronicle/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/darkkronicle/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/darkkronicle/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/darkkronicle/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yjg7hkrn4sjnrlwmmk8fnj31gx8x6037-lix-2.94.0-dev-pre20250827-fe6395c/share`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@bjornfor @kwohlfahrt


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439664
