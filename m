From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/olm: init; nixos/{olm,newt,pangolin,gerbil}: add documentation chapters
Date: Sat, 26 Jul 2025 16:42:52 +0000
Message-ID: <428592.rc2233096651@nixpkgs.nixlore.dev>
In-Reply-To: <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev> <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592#discussion_r2233096651
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.md b/nixos/modules/services/networking/newt.md
> @@ -0,0 +1,31 @@
> +# Newt {#module-services-newt}
> +
> +Newt is a tunneling client for [Pangolin](https://digpangolin.com/). It is designed to securely expose private resources as orchestrated by a Pangolin server. It is the client component of the [Fossorial stack](https://docs.fossorial.io/Getting%20Started/overview#system-diagram).
> +
> +It does not use stateful configuration files; the module simply wraps Newt inside a sandboxed systemd service and uses the Newt command-line flags or environment variables to configure a connection to a Pangolin instance. Thus, this module acts as a more robust alternative to the `nix-shell` commands suggested in the Pangolin dashboard.
> +
> +To set it up, create a file owned by `root` and with permissions `700` to store the `NEWT_SECRET` environment variable. It can also contain other environment variables, like `NEWT_ID` or `PANGOLIN_ENDPOINT` if you wish to set `services.newt.id` and `services.newt.endpoint` to `null`. Below is an example of the environment file's syntax:

```suggestion
To set it up, create a file owned by `root` with permissions `700` to store the `NEWT_SECRET` environment variable. This file may also contain other environment variables, like `NEWT_ID` or `PANGOLIN_ENDPOINT`. This removes the need for `services.newt.id` and `services.newt.endpoint` to be defined in your nix configuration, and keeps them out of the nix store. Below is an example of the environment file's syntax:
```
