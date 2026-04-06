From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Mon, 06 Apr 2026 05:11:15 +0000
Message-ID: <488429.rc3038005884@nixpkgs.nixlore.dev>
In-Reply-To: <488429.rc2795754789@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.rc2795754789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r3038005884
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -62,6 +62,19 @@ in
> [...]
> +      It is recommended to create an explicit systemd oneshot service instead,
> +      that is pulled in at the right time during the boot process.
> +      See https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html
> +      for more information on possible targets that can be used for this.
> +
> +      If you also want to run this service upon waking up from resume, the recommended
> +      method to do so is described here:
> +      https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#sleep.target

@r-vdp Turns out there is a semi-important reason, and another change in this PR ended up demonstrating it. `post-resume.service` was changed to have `after = [ "sleep.target" ];`, but `sleep.target` is actually not as good a target as the ones that were there before, but in a way that would have been avoided using the `ExecStop=` method in the documentation.

`sleep.target` is reached before the sleep state is actually entered; it's just the target that `systemd-hibernate.service` is ordered after, and `systemd-hibernate.service` is the one that actually brings the system into the sleep state (I'm using hibernate for example here but I believe this applies to all the sleep modes). Consequently, `systemd-hibernate.service` and `post-resume.service` actually end up starting simultaneously, before the sleep state. But it's a race condition between `post-resume.service` having any effect and the system actually making it to the sleep state, so e.g. the `hibernate` NixOS test fails nondeterministically now.

The `ExecStop=` / `StopWhenUnneeded=yes` method would have avoided this, because the `ExecStop=` would not have happened until strictly after the system resumes. Now, of course, ordering the service as-is against the different sleep targets that *do* necessarily come after resume, like `hibernate.target`, would have been fine too. But of course having to list out every possible final sleep target rather than just `sleep.target` is less general.
