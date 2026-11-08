From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expand Flatpak service configuration with opt-out for Flatpak background activity
Date: Sun, 08 Nov 2026 13:39:57 +0000
Message-ID: <584948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584948
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `services.flatpak.enable = true;` in NixOS configuration and installed some Flatpak applications manually — e.g.: `flatpak install flahub ...`

Then I've noticed that Flatpak applications are getting updated automatically 🙅‍♂️

```shell
2026-11-08T08:17:12-05:00 uplink systemd[1]: Starting flatpak system helper...
2026-11-08T08:17:12-05:00 uplink systemd[1]: Started flatpak system helper.
2026-11-08T08:17:14-05:00 uplink systemd[1]: var-tmp-flatpak\x2dcache\x2dLWBVY3-com.indomitusgroup.indiaccounting\x2d0UBVY3.mount: Deactivated successfully.
2026-11-08T08:17:14-05:00 uplink systemd[1]: var-tmp-flatpak\x2dcache\x2dLWBVY3-org.musicbrainz.Picard\x2dXMXSY3.mount: Deactivated successfully.
```

And the culprit for this is `flatpak-system-helper`:

```shell
$  systemctl status flatpak-system-helper 
● flatpak-system-helper.service - flatpak system helper
     Loaded: loaded (/etc/systemd/system/flatpak-system-helper.service; linked; preset: ignored)
     Active: active (running) since Sun 2026-11-08 08:17:12 EST; 3min 11s ago
 Invocation: e387daf14cf347279f4115bd004fedfb
   Main PID: 49459 (.flatpak-system)
         IP: 0B in, 0B out
         IO: 96.1M read, 99.9M written
      Tasks: 4 (limit: 38226)
     Memory: 241.3M (peak: 294.6M)
        CPU: 3.983s
     CGroup: /system.slice/flatpak-system-helper.service
             └─49459 /nix/store/rv1vix3jd4nasr5z1hlnq36fq031700l-flatpak-1.18.4/libexec/flatpak-system-helper

Nov 08 08:17:15 uplink flatpak-system-helper[49545]: environment variables, so applications may not
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: be able to find it until you set them. The
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: directories currently searched are:
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /root/.local/share
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /nix/store/rv1vix3jd4nasr5z1hlnq36fq031700l-flatpak-1.18.4/share
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /nix/store/1pxsfca85jkysdvy39716lslr5n5bh75-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /nix/store/rv1vix3jd4nasr5z1hlnq36fq031700l-flatpak-1.18.4/var/lib/flatpak/exports/share/
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /usr/local/share/
Nov 08 08:17:15 uplink flatpak-system-helper[49545]: - /usr/share/
Nov 08 08:17:22 uplink flatpak-system-helper[49459]: system: Pulled appstream2/x86_64 from /var/tmp/flatpak-cache-LWBVY3/repo-wy9y6r
```

Looks like by settings `services.flatpak.enable = true;` (in NixOS) this is automatically configured. Would it make sense to have an option to disable this within that configuration block?

Something like:

```nix
services.flatpak = {
  autoUpdate = false;
  ...
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584948
