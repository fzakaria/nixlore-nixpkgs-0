From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Fri, 30 Jan 2026 13:43:43 +0000
Message-ID: <484382.c3823833838@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3823833838
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @tazjin, please check the new version of the PR.

Doesn't work, in fact it triggered new kinds of errors I haven't seen before which also prevented wpa_supplicant from starting:

```
янв 30 16:02:13 khamovnik systemd[1]: Starting WPA Supplicant instance...
янв 30 16:02:13 khamovnik systemd[1]: Started WPA Supplicant instance.
янв 30 16:02:13 khamovnik wpa_supplicant[1244868]: dbus: Could not request service name: org.freedesktop.DBus.Error.AccessDenied Connection ":1.2340" is not allowed to own the service "fi.w1.wpa_supplicant1" due to security policies in the configuration file
янв 30 16:02:13 khamovnik wpa_supplicant[1244868]: Failed to initialize wpa_supplicant
янв 30 16:02:13 khamovnik systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/EXCEPTION
```

Here is my own commit which properly disables the hardening changes and makes things work again: https://github.com/tazjin/nixpkgs/commit/4f1847795d007ba73059f4e9c08706526fae9249
