From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 15:54:44 +0000
Message-ID: <524127.rc3437183904@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436333699@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436333699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3437183904
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +123,61 @@ in
>            Ensures the named printer is the default CUPS printer / printer queue.
>          '';
>        };
> +      ensureClasses = lib.mkOption {
> +        description = ''
> +          Will regularly ensure that the given CUPS classes are configured as declared. Any manual
> +          overrides to the classes declared here will be overridden eventually. This configuration

When the system is booted or a rebuild is applied to the system, the values from the nixos configuration will take precedence over any values applied by the user imperatively during the session. 

It is *not* impossible for the user to temporarily override class properties imperatively (for example:)

```bash
$ lpadmin -l -p bw | grep "Description"
Description: black and white printer
$ lpadmin -d bw -D "different description now"
$ lpadmin -l -p bw | grep "Description"
Description: different description now
$ reboot
$ lpadmin -l -p bw | grep "Description"
Description: black and white printer
```

I agree that the wording is a little awkward. How about this?:
```diff
- Will regularly ensure that the given CUPS classes are configured as declared. Any manual
- overrides to the classes declared here will be overridden eventually. This configuration
+ Will regularly ensure that the given CUPS classes are configured as declared. Please note
+ that it is possible for some users to temporarily override these properties. If those
+ changes conflict with this configuration, the configuration will take precedence and
+ override them at boot and when a rebuild is applied. This configuration will not delete
```
