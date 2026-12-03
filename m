From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Thu, 03 Dec 2026 16:09:29 +0000
Message-ID: <586729.rc4787599386@nixpkgs.nixlore.dev>
In-Reply-To: <586729.rc4686232870@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.rc4686232870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4787599386
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +                    } else if name == "org.freedesktop.systemd1.TransactionOrderIsCyclic" {
> +                        eprintln!("warning: Failed to {op} {scope} units: {e}\nTrying to {op} individually");
> +                        if let Some(exit_code) = exit_code {
> +                            **exit_code = 4;
> +                        }
> +                        true
> +                    } else {
> +                        false

> Or at least fail with an exit code.

This is kind of happening, no? If we're `false` here the next match arm is evaluated which does fail with an exit code.

> I want to look deeper into what other errors we could get here

Unfortunately, I didn't find any good docs on which errors are to expect, so instead I checked `src/libsystemd/sd-bus/bus-common-errors.h`.

I did rule out everything that isn't `org.freedesktop.systemd1`, e.g. logind and resolved stuff only seems to be used in code-paths where their respective DBus RPC methods are implemented.

What remained on likely errors for me is
* "org.freedesktop.systemd1.BadUnitSetting"
* "org.freedesktop.systemd1.JobFailed"
* "org.freedesktop.systemd1.NoSuchJob"
* "org.freedesktop.systemd1.OnlyByDependency"
* "org.freedesktop.systemd1.TransactionJobsConflicting"
* "org.freedesktop.systemd1.TransactionOrderIsCyclic"
* "org.freedesktop.systemd1.TransactionIsDestructive"
* "org.freedesktop.systemd1.UnitMasked"
* "org.freedesktop.systemd1.UnitGenerated"
* "org.freedesktop.systemd1.UnitLinked"
* "org.freedesktop.systemd1.UnitBadPath"
* "org.freedesktop.systemd1.ConcurrencyLimitReached"
* "org.freedesktop.systemd1.UnitBusy"
* "org.freedesktop.DBus.Error.InvalidArgs"
* "org.freedesktop.DBus.Error.LimitsExceeded"


Leaving out the following manager-specific things:

| Error that we can (likely) ignore | Rationale |
| --- | --- |
| "org.freedesktop.systemd1.NoSuchUnit"| Units that fail on LoadUnit() are filtered out earlier |
| "org.freedesktop.systemd1.NoSuchProcess"| Happens in the codepaths to kill units. AFAIU irrelevant since this would happen in block_on_jobs() in stc. |
| "org.freedesktop.systemd1.NoUnitForPID"| GetUnitByPID / GetUnitByPIDFD are not used in the relevant codepath |
| "org.freedesktop.systemd1.NoUnitForInvocationID"| `manager_load_unit_from_dbus_path` / `method_get_unit_by_invocation_id` are not used in the codepaths |
| "org.freedesktop.systemd1.UnitExists"| Used by portable services and `manager_setup_transient_unit`, neither is applicable for stc-ng's start/stop/restart stuff |
| "org.freedesktop.systemd1.LoadFailed"| If load fails, LoadUnit() should already fail and warn |
| "org.freedesktop.systemd1.NotSubscribed"| `method_unsubscribe()` is not used in the relevant codepath |
| "org.freedesktop.systemd1.AlreadySubscribed"| `method_subscribe()` is not used in the relevant codepath |
| "org.freedesktop.systemd1.JobTypeNotApplicable"| Should already be handled by us checking CanStart et al.. |
| "org.freedesktop.systemd1.NoIsolation"| We don't enqueue Isolate jobs in stc |
| "org.freedesktop.systemd1.ShuttingDown"| I don't think we can recover from this anyways? |
| "org.freedesktop.systemd1.NoSuchDynamicUser"| `method_lookup_dynamic_user_by_name` et al. don't seem to be in codepaths we care about |
| "org.freedesktop.systemd1.NotReferenced"| `Unref()` not used |
| "org.freedesktop.systemd1.NothingToClean"| `systemctl clean` is not being used in the relevant codepaths |
| "org.freedesktop.systemd1.UnitInactive"| Seems to only be used for the jobs itself, not for enqueueing it |
| "org.freedesktop.systemd1.FreezeCancelled"| cgroup freezer not used by the job types we support |
| "org.freedesktop.systemd1.FileDescriptorStoreDisabled"| method_dump_unit_descriptor_store not used |
| "org.freedesktop.systemd1.FrozenByParent"| cgroup freezer not used by the job types we support |
| "org.freedesktop.systemd1.ScopeNotRunning" | Abandon() method is not being used in the relevant codepath |
