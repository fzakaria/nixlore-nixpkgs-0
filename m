From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Mon, 17 Aug 2026 19:23:52 +0000
Message-ID: <461073.rc3798180588@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc3793291830@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc3793291830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3798180588
X-GitHub-Login: usovalx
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

Well, the test seems to work without explicit BindReadOnlyPaths.
