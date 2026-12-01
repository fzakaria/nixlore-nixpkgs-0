From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Tue, 01 Dec 2026 04:10:57 +0000
Message-ID: <595488.rc4749139889@nixpkgs.nixlore.dev>
In-Reply-To: <595488.patch.0b92d48bbe50@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.patch.0b92d48bbe50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4749139889
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/w3m.nix b/nixos/modules/programs/w3m.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      etc = lib.mkIf (cfg.settings != { }) {
> +        "w3m/config".text = settingsFormat cfg.settings;

```suggestion
        "w3m/config".source = settingsFormat.generate "w3m-config" cfg.settings;
```

Suggestion: use `settingsFormat.generate` to follow the pattern in https://nixos.org/manual/nixos/unstable/#sec-settings-nix-representable.
