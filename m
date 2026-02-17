From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: prevent emitting warnings when including an extension that is enabled by default
Date: Tue, 17 Feb 2026 13:07:12 +0000
Message-ID: <491388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When enabling the `xml` extension in a PHP, a warning is emitted, causing issues later on in the builds:

````
$ php --version│

Warning: Module "xml" is already loaded in Unknown on line 0
PHP 8.2.30 (cli) (built: Dec 16 2025 17:18:12) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.2.30, Copyright (c) Zend Technologies                                                       
````

The line `Warning: Module "xml" is already loaded in Unknown on line 0` should not be displayed.

Origin of the issue at https://github.com/loophp/nix-shell/issues/295

### Steps to reproduce

To replicate the issue:

````
$ nix-shell --expr '
let
  pkgs = import ./. {};
in
  pkgs.mkShell {
    packages = [
      (pkgs.php82.withExtensions ({enabled,all}: [ all.xml ] ))
    ];
  }
'
````

Then:

````
$ php --version

Warning: Module "xml" is already loaded in Unknown on line 0
PHP 8.2.30 (cli) (built: Dec 16 2025 17:18:12) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.2.30, Copyright (c) Zend Technologies                                                       
````

The line `Warning: Module "xml" is already loaded in Unknown on line 0` should not be displayed.

This cause issues later on in the `phpComposerBuilderv2` (in `pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash::setComposerEnvVariables`) when executing `COMPOSER_VENDOR_DIR=$(composer config vendor-dir)`. The warning is printed and the `COMPOSER_VENDOR_DIR` is not valid. Leading to failures.

The `xml` extension is enabled by default in PHP:

```
❯ nix-shell --expr '                                                                                                                                                                                                                                                             
  let                                                                                                                                                                                                                                                                            
❯   pkgs = import ./. {};                                                                                                                                                                                                                                                        
  in                                                                                                                                                                                                                                                                             
    pkgs.mkShell {                                                                                                                                                                                                                                                               
      packages = [                                                                                                                                                                                                                                                               
        (pkgs.php82.withExtensions ({enabled,all}: [ ] ))                                                                                                                                                                                                                        
      ];                                                                                                                                                                                                                                                                         
    }                                                                                                                                                                                                                                                                            
  '                                                                                                                                                                                                                                                                              
❯ php -m | grep -i xml                                                                                                                                                                                                                                                           
libxml                                                                                                                                                                                                                                                                           
xml                                                                                                                                                                                                                                                                              
❯    
```



### Expected behaviour

There should not be any warnings emitted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                      
 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                      
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`                                                                                                                                                                                                        
 - multi-user?: `yes`                                                                                                                                                                                                                                                            
 - sandbox: `yes`                                                                                                                                                                                                                                                                
 - version: `nix-env (Nix) 2.31.3`                                                                                                                                                                                                                                               
 - nixpkgs: `/nix/store/qiahzsvigiyp1gbljzv281f7afdrg6ly-4ggd0kb8as38xa0kr730qpnsa89df0x7-source`                                                                                                                                                                                

### Notify maintainers

@NixOS/php 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491388
