From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Wed, 08 Oct 2025 12:58:48 +0000
Message-ID: <449587.c3381394965@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3381394965
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO we should remove that default. We have no way of knowing what a good value there for end users is.

Agreed. This would allow end-users to explicitly declare their relationships with their other schedules. I simply refrained from this because it seemed more controversial than changing 04:40 to 04:44.

Should we pivot to that? I am in favor of that.

> > The reality is that no sane user should bother with this, as evident by this value not having changed in over a decade.
>
> My nix-gc runs around that time and would never finish completely. Just one example to strength my point above.

I am not really familiar with `nix` and the nix-daemon, but it sounds like Nix should not GC artifacts that running processes need. Although, this might be impossible to determine prior to full evaluation, and therefore at all, due to Nix evaluation being lazy.

Either way, tuning schedules would improve this, but would not generally solve the problem.

> > No one should care about a measly 4 minute increase, especially when it is intended to run when no one cares.
> > I do not want to bloat my tree with such a trivial and negligible declaration.
>
> This contradicts itself. Why do you then care about the 4 minute change if no one should care?

That's the point:

> in this case, I cared just enough to submit a PR.

If this discussion continues revolving around whether we should use 04:37, 04:40, or 04:44, then this discussion is pointless and further proves that we should just remove the default value.

> But I don't see/dont understand why we need to change the nixpkgs default because "you don't want to define the value" to the values you like.

This is not what I said. My

> I do not want to bloat my tree with such a trivial and negligible declaration.

statement tried to illustrate that the following loss of elgance might be a shame:
```diff
-system.autoUpgrade.enable = true;
+system.autoUpgrade = {
+  enable = true;
+  dates  = "04:44";
+};
```
Of course this elegance is brittle and assumes hidden functionality and complexity, but at least the code is brief.

> I honestly dont understand the argument why you dont want to set the value if its not fitting for you.

That was never the argument. As previously stated, pretty much any reasonable default value is fine for me:

> Although this is not backed by formal reasearch, I assume any value in the 03:00--05:30 time range is low-traffic. Since I prefer the 04:00--05:00 time range, 04:30 would also be fine for me, but 04:44 is more tempting for the same reasons I changed 04:40 to 04:44.

In fact, anything within a week would be fine for me.

If we remove the default value, I will use the simplest reasonable declaration on my end, entirely ignoring schedule collisions:
```diff
-system.autoUpgrade.enable = true;
+system.autoUpgrade = {
+  enable = true;
+  dates  = "daily";
+};
```
What I will do should have no impact on this proposal, but it might be worth mentioning since most people might just set it to `"minutely"`, `"hourly"`, or `"daily"`.

> And i have checked if there is a conflict for the current date (which was the argument initially to change it to other more magical values).
>
> ```
> rg '\<04:40\>'
> nixos/modules/tasks/auto-upgrade.nix
> 95:        default = "04:40";
>
> pkgs/by-name/xt/xterm/sixel-256.support.patch
> 1:--- xterm-325/graphics.c      2016-05-17 03:04:40.000000000 -0700
> ```
Of course I also checked this before submission. However, this should realistically not impact our decision.

> So IMHO with the current default, there is no direct conflict that is an argument to change the default.

As previously stated, this trivially collides with every schedule that is a multiple of 1, 2, or 5 minutes (`1 * 2^3 * 5 = 40`).

This proposal was about potentially improving the current default without any major change. Unless we merge this or pivot to removing the default value, I will close this PR due to lost of interest. At last.
