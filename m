From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sat, 25 Jul 2026 22:19:27 +0000
Message-ID: <544831.c5080811340@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5080811340
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Linux, the outer derivation explicitly uses stageModules when constructing the inner application, but arbitrary attributes passed through overrideAttrs are not applied to that application. In particular, the postFixup from the https://github.com/NixOS/nixpkgs/pull/538735 use case is added to the outer FHS derivation, whose build does not execute that hook. On Darwin, overrideAttrs still applies directly to the application derivation

I almost passed through most of finalAttrs directly to the unwrapped derivation but that felt like a bad decision. So okay, if you really think that being able to override the package in the same exact way on both Darwin and Linux is that important despite the underlying differences, I'll make it a package argument. I've updated my branch with a new patch that implements your design.

> I also don't think useFHSEnv = false should return the unpatched upstream application. Its executable still requests /lib64/ld-linux-x86-64.so.2, which is absent on a standard NixOS, so disabling the FHS environment does not produce a runnable package. My preference is still to keep the working autoPatchelf implementation as discord and introduce the FHS implementation as discord-fhs first. Once Krisp and the remaining functionality have been tested on NixOS, promoting it to discord would be much easier to justify

Did you read my entire comment? I was aware of and commented on this. I do personally think that this isn't needed, if people absolutely want the patched version for some reason it can be overridden manually. I just wanted to add an option to disable FHSEnv so that it was available for people who might want to do more expansive overriding. I also think adding an entirely new package for this is unnecessary, it's not a separate package but a change to the packaging in order to fix a bug, one that ideally shouldn't cause major differences in practice.
