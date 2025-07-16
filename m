From: "Animus-Surge" <Animus-Surge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/qemu-vm: virtualisation.tpm does not exist
Date: Wed, 16 Jul 2025 20:47:26 +0000
Message-ID: <425910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425910
X-GitHub-Login: Animus-Surge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Trying to emulate tpm 2.0 device with `virtualisation.tpm.enable` yields error stating that the option does not exist. This option is present in the NixOS options search page: https://search.nixos.org/options?channel=25.05&show=virtualisation.tpm.enable .

### Steps to reproduce

1. Enable virtualisation using `virtualisation.libvirtd.enable`
2. Enable tpm virtualisation using `virtualisation.tpm.enable`
3. Attempt system rebuild using `nixos-rebuild`

### Expected behaviour

Successful build and the ability to use a software virtualised tpm 2.0 device in virt-manager

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...                                                                                                                                                                                                   
error:                                                                                                                                                                                                                                 
       … while evaluating the attribute 'config.system.build.toplevel'                                                                                                                                                                 
         at /nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos/lib/modules.nix:359:9:                                                                                                                                       
          358|         options = checked options;                                                                                                                                                                                      
          359|         config = checked (removeAttrs config [ "_module" ]);                                                                                                                                                            
             |         ^                                                                                                                                                                                                               
          360|         _module = checked (config._module);                                                                                                                                                                             
                                                                                                                                                                                                                                       
       … while calling the 'seq' builtin                                                                                                                                                                                               
         at /nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos/lib/modules.nix:359:18:                                                                                                                                      
          358|         options = checked options;                                                                                                                                                                                      
          359|         config = checked (removeAttrs config [ "_module" ]);                                                                                                                                                            
             |                  ^                                                                                                                                                                                                      
          360|         _module = checked (config._module);                                                                                                                                                                             
                                                                                                                                                                                                                                       
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)                                                                                                                                                    
                                                                                                                                                                                                                                       
       error: The option `virtualisation.tpm' does not exist. Definition values:                                                                                                                                                       
       - In `/etc/nixos/configuration.nix':                                                                                                                                                                                            
           {                                                                                                                                                                                                                           
             enable = true;                                                                                                                                                                                                            
           }
```

### Additional context

Running libvirtd on a vm server, using virt-manager on a separate machine to run and view the virtual machines

### System metadata

 - system: `"x86_64-linux"`                                                                                                                                                                                                            
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802746.7282cb574e06`                                                                                                                                                         
 - multi-user?: `yes`                                                                                                                                                                                                                  
 - sandbox: `yes`                                                                                                                                                                                                                      
 - version: `nix-env (Nix) 2.28.3`                                                                                                                                                                                                     
 - channels(root): `"nixos-25.05"`                                                                                                                                                                                                     
 - nixpkgs: `/nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos`          

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425910
