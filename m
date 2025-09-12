From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Fri, 12 Sep 2025 16:37:20 +0000
Message-ID: <436583.rc2344861598@nixpkgs.nixlore.dev>
In-Reply-To: <436583.patch.125dc2330e84@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev> <436583.patch.125dc2330e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#discussion_r2344861598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
> @@ -0,0 +1,141 @@
> [...]
> +          config = instance.settings;
> +          config_env = "RADICLE_NATIVE_CI";
> +          env.PATH = lib.makeBinPath instance.runtimePackages;
> +        }
> +      ) enabledInstances
> +    );
> +
> +    systemd.tmpfiles.settings.radicle-native-ci = lib.listToAttrs (

```suggestion
    systemd.tmpfiles.settings = lib.mkIf (enabledInstances != { }) {
      radicle-native-ci = lib.listToAttrs (
```
