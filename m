From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/servarr: Harden systemd services for sonarr and radarr
Date: Sat, 07 Feb 2026 17:21:31 +0000
Message-ID: <483483.rc2777812347@nixpkgs.nixlore.dev>
In-Reply-To: <483483.patch.0e6ec4bc378b@nixpkgs.nixlore.dev>
References: <483483@nixpkgs.nixlore.dev> <483483.patch.0e6ec4bc378b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483483#discussion_r2777812347
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
> @@ -86,9 +69,39 @@ in
> [...]
> +        RestrictRealtime = true;
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +          "~@debug"
> +          "~@mount"

Same. You need to allow `@chown`, otherwise the feature in `Settings > Media Management > Permissions` called `Should chmod be run when files are imported/renamed?` cannot work. [Because `~@privileged` remove `@chown`](https://github.com/systemd/systemd/blob/8d96a18d90afd7f5a631a28fa4562cf2b8bcf4d8/src/shared/seccomp-util.c#L776).


```suggestion
          "~@mount"
          "@chown"
```
