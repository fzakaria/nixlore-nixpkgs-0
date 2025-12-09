From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Tue, 09 Dec 2025 22:56:09 +0000
Message-ID: <461327.c3634630310@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3634630310
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I mainly tried with trial and error, and with dynamic user, I have this issue:
> 
> ```
> nov. 15 15:20:58 jonquille beszel-agent[403423]: 2025/11/15 15:20:58 WARN Error connecting to systemd err="read unix @->/run/dbus/system_bus_socket: recvmsg: connection reset by peer" ref=https://beszel.dev/guide/systemd
> ```

Should be related to #408800.

I got it working in my personal config without messing around with the user by setting 
```nix
services.dbus.implementation = "broker";
```
as described by the post related to the issue https://discourse.nixos.org/t/systemd-exporter-couldnt-get-dbus-connection-read-unix-run-dbus-system-bus-socket-recvmsg-connection-reset-by-peer/64367/4.

But I got no clue if this would introduce any unintentional side effects, I didn't notice any yet :)
