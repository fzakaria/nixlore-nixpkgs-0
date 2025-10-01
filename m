From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 00:14:20 +0000
Message-ID: <445583.rc2393110450@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2393110450
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,79 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${cfg.waylandPackage}/bin/ringboard-wayland";
> +        Restart = "on-failure";
> +        Slice = "session-ringboard.slice";
> +      };
> +      environment.RUST_LOG = "trace";
> +    };

I'm wondering a bit about this solution. If you were to enable both, what happens when you start either the X11 session or the wayland session? Does both services start, and then one of them fails? If so, maybe we could set `ConditionEnvironment = "XDG_SESSION_TYPE=wayland"` and `ConditionEnvironment = "XDG_SESSION_TYPE=x11"`?

Alternatively, we could go back to just using a script to choose between them at runtime, which makes the entire thing a bit less complex. It can be optimized a bit by using `exec` to replace the parent bash process and using `lib.optionalString` (or equivalent) to not include the other package in the closure when not enabled. Is there a reason you want to avoid this @SUPERCILEX?
