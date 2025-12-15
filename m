From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] Build failure: timidity
Date: Mon, 15 Dec 2025 08:44:26 +0000
Message-ID: <470962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470962
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs/dc05cdb0ced63fee5124d22a5cc43a0eab3a23bb#timidity`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/9nvxgpg0gkrfwa9i0b0gkr5023nh757f-timidity-2.15.0.drv' failed with exit code 2;                                  
       last 25 log lines:                                                                                                                                    
       >   389 | int line_fold();
       >       |     ^~~~~~~~~   
       > nkflib.c: In function 'j_oconv':
       > nkflib.c:1694:16: error: too many arguments to function 'line_fold'; expected 0, have 2
       >  1694 |         switch(line_fold(c2,c1)) {                                                                                                          
       >       |                ^~~~~~~~~ ~~                                               
       > nkflib.c:389:5: note: declared here
       >   389 | int line_fold();           
       >       |     ^~~~~~~~~   
       > nkflib.c: At top level:
       > nkflib.c:1829:1: error: conflicting types for 'line_fold'; have 'int(int,  int)'                                                                    
       >  1829 | line_fold(int c2, int c1)                                                 
       >       | ^~~~~~~~~                
       > nkflib.c:389:5: note: previous declaration of 'line_fold' with type 'int(void)'                                                                     
       >   389 | int line_fold();                                                          
       >       |     ^~~~~~~~~   
       > nkflib.c: In function 'mime_ungetc':
       > nkflib.c:2233:1: warning: old-style function definition [-Wold-style-definition]                                                                    
       >  2233 | mime_ungetc(c)                                                            
       >       | ^~~~~~~~~~~   
       > make[2]: *** [Makefile:533: nkflib.o] Error 1
       > make[2]: Leaving directory '/build/TiMidity++-2.15.0/utils'
       > make[1]: *** [Makefile:386: all-recursive] Error 1         
       > make[1]: Leaving directory '/build/TiMidity++-2.15.0'
       > make: *** [Makefile:325: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05.20251204.835c620`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251203-dev_3fcfedc
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/a98jk522y8c45cx8yfa20nblkljnhaph-lix-2.95.0-pre20251203-dev_3fcfedc/share`
 - nixpkgs: `/nix/store/1l10zj1vfgmgdk2y257wqlj03ydh52vm-source`

### Notify maintainers

@MarcWeber 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470962
