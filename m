From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_rt_*: updates
Date: Sat, 10 Jan 2026 16:19:33 +0000
Message-ID: <478421.rc2678793403@nixpkgs.nixlore.dev>
In-Reply-To: <478421.rc2678718657@nixpkgs.nixlore.dev>
References: <478421@nixpkgs.nixlore.dev> <478421.rc2678718657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478421#discussion_r2678793403
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix
> @@ -0,0 +1,67 @@
> [...]
> +          name = "rt";
> +          patch = fetchurl {
> +            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
> +            hash = "sha256-+mjg+g8EkSWxudBVjRf1fsW6dNO63XJ2/3y0VQqfGzQ=";
> +          };
> +        };
> +      in
> +      [ rt-patch ] ++ kernelPatches;

Ah, I misremembered: RT_PREEMPT is part of 6.12, ~~but apparently not all of the rt patches, hence this is actually valid.~~

---

EDIT: to quote the rt kernel page

> Since then the patch contains features and optimizations which are not yet merged into the official kernel. 

So, for 6.12 and later this is just an "early access" thing. Which is IMHO not enough to keep this custom kernel flavor in nixpkgs.

---

That being said, your patch is incomplete: you only added the file, but didn't call it from `pkgs/top-level/linux-kernel.nix`.

>  I just wanted to test 6.18 so what I did was what it said in update-rt.sh

6.18 seems to no longer need any patches though, just said config options to be enabled. That's why the linux-rt-stable tree only goes until 6.12, it seems as if 6.13 and onward has the necessary patches.

> Also, another thing I saw is that the add/update script is not very well done because no matter which version you add, in that package.nix there will be isLTS = true; even if the kernel is not LTS.

Editing Nix files programatically is hard. The isEOL was added much later than the update script.

That being said, the days for it are counted anyways: now that everything of the rt kernel seems to be upstream starting at 6.13, this code-path isn't needed anyways.

> Someone that wants should convert the script to python like the other non RT kernel versions, to give them more flexibility for what gets created/updated.

Given the reasoning above, I don't think it's worth anyone's time: the script will disappear once all rt variants we have become EOL anyways.
