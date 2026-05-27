From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd-ng: don't error out if a copy source is nonexistent
Date: Wed, 27 May 2026 17:52:33 +0000
Message-ID: <524907.r4374744197@nixpkgs.nixlore.dev>
In-Reply-To: <524907@nixpkgs.nixlore.dev>
References: <524907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524907#pullrequestreview-4374744197
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, no, this is the wrong approach. It should not be `make-initrd-ng`'s job to guess whether you meant what you said. When you tell it to copy certain files in, it should do as instructed or else fail. If those files don't exist, then it's the caller's fault for telling `make-initrd-ng` to use files it shouldn't have been told to use.

> A concrete example of a system configuration that requires this change to build successfully is
> 
> ```nix
>   boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linuxManualConfig {
>     inherit (pkgs.linuxKernel.packageAliases.linux_default.kernel)
>       src version modDirVersion;
>     configfile = ./monolithic.kconf;
>   });
> ```
> 
> where `monolithic.kconf` specifies `CONFIG_MODULES=n`.  The modules-shrunk package for a monolithic kernel is completely empty -- not even an empty `lib/modules` directory -- so, without this change, make-initrd-ng barfs because it always tries to copy `/lib/modules` into the initrd.
> 
> (Arguably, make-initrd-ng should instead notice when it's working with a monolithic kernel and should skip trying to copy the contents of modules-shrunk; but *I* would argue that the empty modules-shrunk *is* sufficient notification that the kernel is monolithic, and therefore, this *is* noticing and skipping it.)

This is not stuff that should be fixed in `make-initrd-ng`. This particular problem should be fixed by excluding the nonexistent files when the kernel is not modular. And indeed, we already do that:

https://github.com/NixOS/nixpkgs/blob/243d5b19efd17f8a698bbca705e22dc6b4b337f3/nixos/modules/system/boot/systemd/initrd.nix#L50-L54

https://github.com/NixOS/nixpkgs/blob/243d5b19efd17f8a698bbca705e22dc6b4b337f3/nixos/modules/system/boot/systemd/initrd.nix#L584-L593

So actually your issue is just that eval-time inspection of the kconfig is extremely error prone. See this thread about it: https://github.com/NixOS/nixpkgs/pull/512636

(I also just learned a new bug that even when we read the `configfile` at eval time. We still don't represent `CONFIG_FOO=n` at all; only `=y` / `=m`, so your `=n` is getting ignored and treated as not existing in the config):

https://github.com/NixOS/nixpkgs/blob/243d5b19efd17f8a698bbca705e22dc6b4b337f3/pkgs/os-specific/linux/kernel/build.nix#L39

---

So I think the actual solution to your problem involves a few layers.

- As I laid out in the linked thread, we really need to fix the eval-time kconfig information. It should only ever provide either accurate or indeterminate information, never inaccurate information, and it should provide that accurate information in more scenarios (e.g. it should be possible to know `MODULES` at eval time in your scenario since the `configfile` is a path, not a derivation: https://github.com/NixOS/nixpkgs/blob/243d5b19efd17f8a698bbca705e22dc6b4b337f3/pkgs/os-specific/linux/kernel/build.nix#L69-L71).
- When the information is indeterminate, assumptions about the kconfig should be checked at build time. In this case, the initrd module should not simply assume that a lack of `MODULES` information means the kernel has modules; since the information isn't available at eval time, it does just need to pick the assumption it wants to have, but it should also check that the assumption is correct at build time. Frankly, it's already doing this. The build-time error you got that the necessary files don't exist *is* a build-time check about this. But it would be nicer if we could have a dedicated option for required kconfig conditions to check at build-time, especially since the error in this case would be more useful. Regardless, the build failure is a desirable outcome when we can't tell at eval time that modules are disabled. Which leads into what the user should be able to do about it when they get that error:
- The user should be able to control all of this by making the eval-time kconfig information more accurate. When the user's `configfile` can't be read at eval time, they should be able to add the information needed. i.e. Something similar to `structuredExtraConfig` should let you tell the kernel expression what its kconfig looks like (and should be checked for accuracy at build time). That way the user can correct the absence of information that you're dealing with here.

---

In the meantime, what you can do instead is either fix the bug I mentioned where `readConfig` doesn't respect `=n`, or you can pass an accurate `config` argument to `linuxManualConfig` (it will be on you to make sure it stays accurate as you change your `configfile`, but you should only need to provide the few needed keys, not the whole `configfile`'s worth)
