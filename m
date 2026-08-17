From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Mon, 17 Aug 2026 01:10:09 +0000
Message-ID: <461073.rc3793291830@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3793291830
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,94 @@
> [...]
> +      serviceConfig = {
> +        Type = "notify";
> +        Restart = "always";
> +        ExecStart = "${cfg.package}/bin/udp514-journal";
> +        BindReadOnlyPaths = [
> +          "/run/systemd/journal/socket"
> +          "-/run/systemd/notify"
> +        ];

I think the notify socket will be mounted automatically by systemd due to the `Type`, see note about `NotifyAccess`: www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RootDirectory=
