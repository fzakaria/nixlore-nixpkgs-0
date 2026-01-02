From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 11:16:49 +0000
Message-ID: <476020.rc2657540226@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657109311@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657109311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657540226
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +    users = {
> +      groups.${name} = { };
> +      users.${name} = {
> +        description = "Sandhole daemon user";
> +        group = name;
> +        isSystemUser = true;
> +      };
> +    };

In my initial testing, I haven't been able to make DynamicUser work with an external service like Agnos, which would generate certificates for Sandhole under its user. The reason seems to be that the `/var/lib/sandhole` directory is owned by the dynamic user rather than the one set in `security.agnos.user`.

If only Sandhole itself was touching its own files, a named DynamicUser would make more sense over a plain system user, but that's usually not the case. Given that (from my understanding) DynamicUser seems to let systemd manage permissions for isolation first and foremost, I'm not sure if there's a different way to make this configuration work.
