From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nordvpn: order nordvpnd after its socket
Date: Thu, 29 Oct 2026 11:40:56 +0000
Message-ID: <580056.c6495679543@nixpkgs.nixlore.dev>
In-Reply-To: <580056@nixpkgs.nixlore.dev>
References: <580056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580056#issuecomment-6495679543
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you can remove most of the description in your commit message. The commit's title contains sufficient information.
> 
> Remove:
> 
> ```
> `Requires = "nordvpnd.socket"` was set in serviceConfig, so it ended up in
> the [Service] section, where systemd ignores it ("Unknown key 'Requires' in
> section [Service], ignoring"). The service then had no dependency on or
> ordering against its socket, and since it is also wanted by default.target,
> switch-to-configuration could start nordvpnd before nordvpnd.socket. The
> socket then refused to start ("Socket service nordvpnd.service already
> active, refusing"), failing the activation.
> 
> Move it to the unit level as requires/after.
> ```

Done, thanks.
