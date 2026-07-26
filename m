From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 26 Jul 2026 03:14:38 +0000
Message-ID: <544831.c5081758851@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5081758851
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to put this up front, this is my take **as one of the Discord maintainers**. I'd like the other maintainers to give their takes too. I'm not trying to make this decision alone

> I almost passed through most of finalAttrs directly to the unwrapped derivation but that felt like a bad decision.

Yeah, I agree. Passing arbitrary `finalAttrs` into another derivation would be a bad interface, and that isn't what I was asking for

What I mean is specifically that both platforms should accept the application derivation through the same `unwrapped` package argument. The implementations can still be completely different, and `discord.overrideAttrs` does not need to target the same derivation layer on both platforms

That also matches the [documented distinction](https://github.com/NixOS/nixpkgs/blob/9df45099c24df34e4555d912a7f4645f58895c4b/doc/using/overrides.chapter.md#L7-L59): `override` calls the package function again with different arguments, while `overrideAttrs` modifies one derivation

> So okay, if you really think that being able to override the package in the same exact way on both Darwin and Linux is that important despite the underlying differences, I'll make it a package argument. I've updated my branch with a new patch that implements your design.

Thanks, the package argument is the direction I meant

I tested the new `unwrapped` override flow on the current branch. On Linux it works, including chained overrides

On Darwin, the first override returns the replacement, but a replacement created from `pkgs.discord.unwrapped.overrideAttrs` still exposes the original package through its own `passthru.unwrapped`. A second override based on `first.unwrapped` therefore starts from the original again and loses the first change

So after overriding `unwrapped`, the selected derivation is not re-exposed correctly through `passthru.unwrapped` on Darwin

> Did you read my entire comment? I was aware of and commented on this.

Yes, including the body of the [linked commit](https://github.com/sophiebsw/nixpkgs/commit/de8f98882abb67d7a545dbae4e467698d4991dac)

It says:

> creates a new wrapper.nix file to hold variables shared across platforms (e.g. stageModules, disableBreakingUpdates, passthru). when called with useFHSEnv = false, this will callPackage either linux.nix or darwin.nix as appropriate

I saw that, and sharing those parts in a wrapper makes sense

The distinction is that the same commit removes `autoPatchelfHook` and the existing Linux library setup from `linux.nix`. Its wrapper also explicitly warns that `useFHSEnv = false` will cause runtime errors on Linux. So that option returns the Linux application without either FHS or the previous `autoPatchelf` setup

The commit also says:

> when called with useFHSEnv = true on linux (the default), it will instead output a derivation built using buildFHSEnv, that exposes the inner linux.nix package as an overrideable attribute

That is the interface I was responding to. In the linked commit, `unwrapped` is an attribute of the outer Linux FHS derivation, but it is not an argument to the package function and no equivalent is exposed on Darwin. Making it a package argument fixes that part without forwarding `finalAttrs`

And:

> useFHSEnv defaults to *and is asserted to be* false on darwin, due to a lack of the buildFHSEnv utility

That's fine. I was never suggesting using FHS on Darwin. Darwin can use the selected `unwrapped` package directly while Linux puts it inside the FHS environment

You also separately said:

> Also, if you want, I could preserve the existing approach to the package (i.e. autopatchelf) as an option

My paragraph was saying yes to that offer. I wasn't trying to tell you that the raw package was broken when you already knew that

> I do personally think that this isn't needed, if people absolutely want the patched version for some reason it can be overridden manually.

Assuming by "patched version" you mean the existing `autoPatchelf` implementation, this is where we disagree

I understand that `useFHSEnv = false` was added for people who want to replace or more extensively override the inner package. That's a valid use case, but it does not preserve the existing implementation. Reconstructing that implementation downstream is different from keeping it available in nixpkgs during the change

> I also think adding an entirely new package for this is unnecessary, it's not a separate package

I don't mean `discord-fhs` as a permanently separate application. It would be a temporary name for the alternative Linux packaging. As I said in my [first comment](https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5062539882):

> If it works well, `discord` could move to the FHS implementation and `discord-fhs` could become an alias.

You also described this as a major change in your previous comment:

> But given that this is a major change that doesn't need to be backported, I don't mind waiting for that to be merged and aiming for the next release.

I agree with that. It replaces the Linux runtime packaging, so introducing that implementation separately first makes sense to me

> but a change to the packaging in order to fix a bug, one that ideally shouldn't cause major differences in practice.

I think calling this simply "a bug" blurs two separate things

Discord [intentionally disables Krisp](https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1320781446) when its signature check against the running executable fails. The current `autoPatchelf` packaging modifies that executable, which causes it to fail Discord's check

So the missing functionality is a user-facing limitation in the nixpkgs package, but the behavior triggering it is deliberate upstream validation, not an accidental packaging mistake. Discord intentionally refuses to enable Krisp when that validation fails

The FHS approach avoids modifying the executable and therefore avoids that particular trigger, but replacing the Linux runtime packaging is still a separate implementation decision

In https://github.com/NixOS/nixpkgs/pull/506089, which I later closed, I proposed working around the same check while keeping the existing packaging structure on Linux and Darwin. I'm not saying that implementation needs to be revived, only that addressing the Krisp limitation and replacing the Linux package with FHS are not the same decision

So **my** preference is still to fix the new Darwin `passthru.unwrapped` issue, keep the existing `discord` packages for now, expose the FHS Linux implementation as `discord-fhs`, and decide separately whether it should become the default later
