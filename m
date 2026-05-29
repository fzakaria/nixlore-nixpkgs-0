From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd-ng: don't error out if a copy source is nonexistent
Date: Fri, 29 May 2026 05:37:55 +0000
Message-ID: <524907.c4571055113@nixpkgs.nixlore.dev>
In-Reply-To: <524907@nixpkgs.nixlore.dev>
References: <524907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524907#issuecomment-4571055113
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all the eval-time checks of kernel configuration should be moved to build time.

The problem is that there just *are* things we want to do at eval time. It's reasonable for configuration to differ depending on kconfig. I agree though that we should not use eval-time information that could be inaccurate, and that's exactly why build-time assertions to check eval-time assumptions would be helpful; it would ensure the assumption is accurate.

> An option that is not set should be treated as an option that's off, because that's what it means to the kernel itself.

Right but that's *not* what we have on the eval-time said. A kconfig being unset at eval-time doesn't mean it's disabled; it means *you don't know what it is*. If `isSet "FOO" -> isYes "FOO"` is wrong, it's not because the `isSet` needs to be removed, it's because it needs to be an assertion.

All that said, I can see the argument for making the configuration of the modules hierarchy in the initrd a build-time configuration rather than an eval-time. That one does not need to be eval-time. My main point here is just that, for the cases where eval-time configuration makes sense, it *can* be made sane; we just have to make it an error to use indeterminate information, and check at build-time that the information we used ended up being correct (which, it often should be prescriptive, e.g. if `structuredExtraConfig` both provided eval information and controlled the kconfig). I get that the kernel's config logic messes with the things you try to set, but we can and do check for the accuracy of things. The structured config we pass in from eval is checked in the final `configfile` output and errors if something didn't match.

>  You may consider this specific patch withdrawn.

I'll go ahead and close this then.
