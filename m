From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: harden systemd service
Date: Mon, 10 Aug 2026 07:42:34 +0000
Message-ID: <547944.rc3747530885@nixpkgs.nixlore.dev>
In-Reply-To: <547944.patch.8fa7cef2559e@nixpkgs.nixlore.dev>
References: <547944@nixpkgs.nixlore.dev> <547944.patch.8fa7cef2559e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547944#discussion_r3747530885
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -71,6 +71,41 @@ in
> [...]
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +          "~@debug"
> +          "~@mount"
> +          "@chown"

The three you have here should be dropped. `@debug` and `@mount` aren't in `@system-service` already. And bazarr never calls `chown`, so no need to give it the capability. On the other hand, `~@resources` seems like an easy win.
```suggestion
          "~@resources"
```
