From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/automatic-timezoned: fails to keep GeoClue alive
Date: Sun, 12 Jul 2026 20:23:24 +0000
Message-ID: <478774.c4952639839@nixpkgs.nixlore.dev>
In-Reply-To: <478774@nixpkgs.nixlore.dev>
References: <478774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478774#issuecomment-4952639839
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent way too much time trying to debug this... I think that this is actually an issue with the GeoClue Agent (or rather, the Gnome implementation of it).

Context on my system: I have both Sway and Gnome enabled on my laptop (mainly use Sway, but have Gnome as a fallback). I think it makes most sense to use automatic-timezoned on something like Sway (since Gnome already has its own settings UI)

> Logs look the same as https://github.com/maxbrunet/automatic-timezoned/issues/444

I think this is unfortunately common: I wish that automatic-timezoned provided more debug information in its logs.

At the beginning, I tried to run this in Sway, and everything failed, even the `where-am-i` ( `/nix/store/mjzc8bvc146jp22b0kqn2z96kkaz64hd-geoclue-2.7.2/libexec/geoclue-2.0/demos/where-am-i` ) test binary. Eventually I realised that the issue was that Geoclue expects to rely on the Agent provided by Gnome by default (at least if you have Gnome installed on your system). Before figuring out how (if it was possible) to run it within Sway, I continued within Gnome.

Among the several things that I tried when troubleshooting this, I set

```
services.geoclue2.appConfig = {
  "automatic-timezoned" = {
    users = lib.mkForce [];
  }
};
```

This yielded this section in the geoclue.conf, and allowed: 

```
> grep automatic-timezoned -A 3 /etc/geoclue/geoclue.conf
[automatic-timezoned]
allowed=true
system=true
users=
> /nix/store/cirl5m630yh67fc27xxzj4im5y79yxl9-automatic-timezoned-2.0.126/bin/automatic-timezoned
[INFO automatic_timezoned] Starting automatic-timezoned 2.0.126...
[INFO automatic_timezoned] Set timezone to "America/Moncton"
^C⏎
> sudo -u automatic-timezoned /nix/store/cirl5m630yh67fc27xxzj4im5y79yxl9-automatic-timezoned-2.0.126/bin/automatic-timezoned
[INFO automatic_timezoned] Starting automatic-timezoned 2.0.126...
Error: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.NoReply"), Some("Remote peer disconnected"), Msg { type: Error, serial: 4294967295, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 2, body: Str, fds: [] })
```

To successfully manually run the automatic-timezoned binary as my own user, while it kept failing when run under `automatic-timezoned`.

I also tried (just for troubleshooting), to change the automatic-timezoned systemd service to run as my own user, but it would eventually fail (because the systemd service wouldn't be able to interactively ask for permissions, I didn't save that error message).

I also tried to `lib.mkForce` an empty list as `services.geoclue2.whitelistedAgents` since [the requirements](https://github.com/maxbrunet/automatic-timezoned#requirements) suggest 

> The user must have a running GeoClue agent or the GeoClue configuration must allow the absence of agent with an empty agent whitelist (see also [Stebalien/localtime - Configuring GeoClue](https://github.com/Stebalien/localtime#configuring-geoclue), [geoclue/geoclue#74](https://gitlab.freedesktop.org/geoclue/geoclue/-/issues/74))

and [Stebalien/localtime - Configuring GeoClue](https://github.com/Stebalien/localtime#configuring-geoclue) suggests

> Disable geoclue agents by clearing the agent whitelist in /etc/geoclue/geoclue.conf. This is by far the simplest approach, but it will allow arbitrary apps to get your location.

Unfortunately, emptying the whitelist just caused all requests (even by the test  `where-am-i` binary) to fail. Confusingly, undoing that change (wtih a `nixos-rebuild switch`) didn't restore the functionality. I suspect this is because the agent might actually be provided by the gnome-shell binary itself, and there's no way to restart it (in Gnome 50, at least), without logging off completely and logging back in.

(One thing that I haven't tried: empty the whitelist, log out and log back into Gnome... but I doubt that would've allowed for it to work)

By checking with `dbus-monitor`, it seems that the `org.freedesktop.DBus.Error.NoReply` issue happened when automatic-timezoned called the [org.freedesktop.GeoClue2.Manager.GetClient](https://www.freedesktop.org/software/geoclue/docs/gdbus-org.freedesktop.GeoClue2.Manager.html#gdbus-method-org-freedesktop-GeoClue2-Manager.GetClient), so I don't think that any of the other requirements explain the errors that we're seeing:

I think that polkit would be involved later, when actually making requests to the client or actually trying to set the timezone... and the other dbus and systemd services have already been defined, and don't think that anything changed substantially in there.

Something in Gnome changing, and breaking the Agent used by GeoClue for authorization is my current hypothesis. Knowing this, the workaround was simple:

```
services.geoclue2 = {
    enableDemoAgent = lib.mkForce true;
};
```

The demo agent seems to at least allow requests (you need to `mkForce` it, because it otherwise [conflicts with what's set by Gnome](https://github.com/NixOS/nixpkgs/blob/8f0500b9660505dc3cb647775fe9a978a74b5283/nixos/modules/services/desktop-managers/gnome.nix#L408).

Ultimately, as pointed out in [Stebalien/localtime - Configuring GeoClue](https://github.com/Stebalien/localtime#configuring-geoclue)

> GeoClue is stubbornly a Gnome and desktop-centric service. There's no way (literally) to use it from a system service without manual intervention, unless you can convince them to add your app to a whitelist

So, if my current workaround stops working... and if there's not going to be another separate effort to create a Nixos-specific Geoclue Agent (or Sway-specific Geoclue), I think it might be simpler to ditch Geoclue (and automatic-timezoned)... probably in favour of [tzupdate](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/misc/tzupdate.nix)?
 
PS: another thing that I stumbled upon while debugging, and that confused me as to the need of having Agents for GeoClue:

https://gitlab.freedesktop.org/geoclue/geoclue/-/work_items/76 and the related [commit](https://gitlab.freedesktop.org/geoclue/geoclue/-/commit/87e60ed97843f1a59db46c320aa048cb064a0f08). It seems that providing a desktop_id is not even needed (but when I tried manually with a Python script that used gio+glib, I was getting errors if I didn't provide a desktop_id 🤔 )

PPS: I also am not sure about why [`automatic-timezoned-geoclue-agent`](https://github.com/NixOS/nixpkgs/blob/62290c9d1b6ff9e155da4da1de774cdd706cf48a/nixos/modules/services/system/automatic-timezoned.nix#L72), which seems to be enabled by default, is not enough to make everything work (maybe it would, if I didn't have gnome installed?)
