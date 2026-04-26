From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 16:07:07 +0000
Message-ID: <510650.rc3143758926@nixpkgs.nixlore.dev>
In-Reply-To: <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev> <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#discussion_r3143758926
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix
> @@ -0,0 +1,381 @@
> [...]
> +        # trustedConnections -> ensureProfiles UUID resolution
> +        (map (name: {
> +          assertion =
> +            config.networking.networkmanager.ensureProfiles.profiles ? ${name}
> +            && config.networking.networkmanager.ensureProfiles.profiles.${name}.connection ? uuid;
> +          message =
> +            "services.nmtrust.trustedConnections references '${name}' "
> +            + "but no matching ensureProfiles entry with a UUID exists.";

```suggestion
            + "but no matching networking.networkmanager.ensureProfiles entry with a UUID exists.";
```
