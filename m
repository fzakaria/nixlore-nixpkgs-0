From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 11:46:41 +0000
Message-ID: <547296.rc4454233153@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4454233153
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix b/pkgs/by-name/am/amethyst-mod-manager-unfree/package.nix
> @@ -0,0 +1,6 @@
> +{
> +  amethyst-mod-manager,
> +}:
> +amethyst-mod-manager.override {
> +  enableUnfree = true;

We could simplify this and remove the `enableUnfree` toggle, as currently `_7zz-rar` is the only unfree 'thing':
```suggestion
  _7zz = _7zz-rar;
```
That way the base package doesn't need to "know" whether it has unfree inputs or not. Totally up to you.
