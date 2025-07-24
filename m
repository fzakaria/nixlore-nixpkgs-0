From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:46:52 +0000
Message-ID: <426692.rc2229032400@nixpkgs.nixlore.dev>
In-Reply-To: <426692.patch.a48bc46a3eb2@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.patch.a48bc46a3eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2229032400
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -68,9 +68,9 @@ in
> [...]
>            '';
>  
> -          modifiedSystemConf.configuration.systemd.extraConfig = ''
> -            # Hello world!
> -          '';
> +          modifiedSystemConf.configuration.systemd.settings.Manager = {
> +            DummyTestConfig = "Hello World!";
> +          };

This will start failing if we become able to test these configurations against the schema at build time.

```suggestion
          modifiedSystemConf.configuration.systemd.settings.Manager = {
            RuntimeWatchdogSec = "auto";
          };
```

or something? Or the other test does `DefaultEnvironment = "XXX_SYSTEM=foo";`.
