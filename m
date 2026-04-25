From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/config/sysctl: Setting vm.mmap_rnd_bits fails on Raspberry Pi 4
Date: Sat, 25 Apr 2026 23:11:44 +0000
Message-ID: <513512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513512
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When running a `nixos-rebuild switch` with a recent version of NixOS, restarting the `systemd-sysctl.service` fails with `systemd-sysctl[25375]: Couldn't write '33' to 'vm/mmap_rnd_bits': Invalid argument`.  I am running this on a Raspberry Pi 4 Model B Rev 1.2.  It seems like the `nixos/modules/config/sysctl.nix` was recently updated and does not respect the `CONFIG_ARCH_MMAP_RND_BITS_MAX=24` in the kernel config.

### Steps to reproduce

I don't know if this Raspberry Pi-specific, but if it is, then this issue should happen when `nixos-rebuild switch`'ing after 4971c9331a72deeda85ba8d8018a5b07ee6f1635 is applied since it seems change the default `vm.mmap_rnd_bits` value.

### Expected behaviour

Should obey the kernel config-specified max.

### Screenshots

_No response_

### Relevant log output

```console
× systemd-sysctl.service - Apply Kernel Variables                                                                                                                                                                   
     Loaded: loaded (/etc/systemd/system/systemd-sysctl.service; enabled; preset: ignored)                
    Drop-In: /nix/store/2ipxdj3k8v911mh334044yq8haf1fz8v-system-units/systemd-sysctl.service.d            
             └─overrides.conf                        
     Active: failed (Result: exit-code) since Sat 2026-04-25 18:52:30 EDT; 765ms ago                      
   Duration: 1min 12.911s                            
 Invocation: 61570baa4eb0405cb567f6423228ddb2        
       Docs: man:systemd-sysctl.service(8)           
             man:sysctl.d(5)                         
    Process: 25375 ExecStart=/nix/store/fy4qc11zglik99wwypmll8agwfcdmkph-systemd-258.5/lib/systemd/systemd-sysctl (code=exited, status=1/FAILURE)
   Main PID: 25375 (code=exited, status=1/FAILURE)                                                        
         IP: 0B in, 0B out                           
         IO: 0B read, 0B written                     
   Mem peak: 2M                                      
        CPU: 54ms                                    
                                                     
Apr 25 18:52:30 pion systemd[1]: Starting Apply Kernel Variables...                                       
Apr 25 18:52:30 pion systemd-sysctl[25375]: Couldn't write '25' to 'vm/mmap_rnd_bits': Invalid argument   
Apr 25 18:52:30 pion systemd[1]: systemd-sysctl.service: Main process exited, code=exited, status=1/FAILURE
Apr 25 18:52:30 pion systemd[1]: systemd-sysctl.service: Failed with result 'exit-code'.                  
Apr 25 18:52:30 pion systemd[1]: Failed to start Apply Kernel Variables.                                  
```

### Additional context

I'd be interested in opening a PR for this, although I am relatively new to contributing to NixOS.  I imagine there is a way to query the kernel config and default to max allowable, but I'd need to nose around to figure it out.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20260421.10e7ad5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`

### Notify maintainers

Not sure who the maintainer is, but I believe the commit was made by @edef1c. 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513512
