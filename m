From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] xencelabs: init at 1.3.4-26
Date: Tue, 03 Feb 2026 02:33:12 +0000
Message-ID: <486455.c3838626040@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455#issuecomment-3838626040
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one current issue that seemingly needs to be resolved. For some reason, I can adjust the config, then completely close the application, but upon opening the application again, it overwrites the ``~/.local/share/xencelabs/config/config.xml`` file, and from what I can gather, the custom checks added to the ``start.sh`` to check if the config files already exist before copying them doesn't seem to change this in any meaningful way. Copying the config folder initially still is necessary, but the ``config.xml`` scenario remains an issue.

The second issue, and I'm unsure if it has to do with Wayland on KDE, is that keyboard input doesn't seem to work inside of the UI. I suspect that it has to do with this, and might be down to how I'm wrapping that:
```
❯ xencelabs
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
Qt: Failed to create XKB context!
Use QT_XKB_CONFIG_ROOT environmental variable to provide an additional search path, add ':' as separator to provide several search paths and/or make sure that XKB configuration data directory contains recent enough contents, to update please see http://cgit.freedesktop.org/xkeyboard-config/ .
---------screen count:1
```

**EDIT:** The XKB config issue has been fixed. Now, all that's left in theory should be the config problem and verifying that the config module works properly.

**EDIT 2:** I narrowed down the problem for the config folder to the user permissions being set to read only. I have updated this in the launch script accordingly. Both issues should (in theory) be fixed now.
