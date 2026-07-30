From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Thu, 30 Jul 2026 22:06:31 +0000
Message-ID: <540530.rc3686569316@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3686569316
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +      systemd.tmpfiles.settings."10-noctalia-greeter" = {
> +        "/var/lib/noctalia-greeter".d = {
> +          inherit user group;
> +          mode = "0750";
> +        };
> +      }
> +      // lib.optionalAttrs (cfg.settings != { }) {
> +        "/var/lib/noctalia-greeter/greeter.toml"."C+" = {

sorry i got this wrong initially, `C+` doesn't actually overwrite the file (the manpages are a bit unclear but i tested and it doesn't work). we should use `L+` instead to create and/or overwrite a symlink to the nix store.

(this won't work with the current version of noctalia-greeter in nixpkgs because it writes state to the file, but the new version releasing today makes greeter.toml only require read-only, so we should wait for the version bump on that before merging the module)
