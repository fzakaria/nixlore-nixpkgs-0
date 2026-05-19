From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Tue, 19 May 2026 10:51:22 +0000
Message-ID: <490941.c4487011666@nixpkgs.nixlore.dev>
In-Reply-To: <490941@nixpkgs.nixlore.dev>
References: <490941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490941#issuecomment-4487011666
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just experienced a coredump when navigating to context menu "Settings" > "Configure Okular" > "Annotations" > "Inline Note" > "Color"...
It dumps with `Settings schema 'org.gtk.Settings.ColorChooser' is not installed`:

```log
systemd[2987]: Started Okular - Document Viewer.
okular[53314]: Couldn't load pipewire-0.3 library
okular[53314]: Couldn't resolve pipewire-0.3 symbols
okular[53314]: Trying to enable pgp signatures, but pgp not enabled in this build
okular[53314]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
okular[53314]: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
systemd-coredump[53355]: Process 53314 (.okular-wrapped) of user 1000 terminated abnormally with signal 5/TRAP, processing...
kernel: traps: .okular-wrapped[53314] trap int3 ip:76d1a5bb116f sp:7fff2a2c8230 error:0 in libglib-2.0.so.0.8600.3[6f16f,76d1a5b65000+aa000]
systemd[1]: Started Process Core Dump (PID 53355/UID 0).
```

Do you think this is related to this issue?

For context: I'm using ocular on GNOME on 25.11
