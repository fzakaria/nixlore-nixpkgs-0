From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 21:02:24 +0000
Message-ID: <483360.rc2750009481@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2747244519@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2747244519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2750009481
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +        ::: {.note}
> +        Overriding this does not change the default scheduler; you should set `services.scx-loader.config.default_scheduler` for it.
> +        :::
> +      '';
> +    };
> +
> +    config = lib.mkOption {

I looked at it again, you are right about the fact that it doesn't fail if the file is missing and so, I think you approach is good. But, the logic is incorrect.

Your `lib.mkIf` will still try to create a file and fail to build with `error: The option 'environment.etc."scx_loader.toml".source' was accessed but has no value defined. Try setting the option.`.

This should work:
```diff
-    environment = {
-      systemPackages = [ cfg.package ] ++ cfg.schedsPackages;
-      etc."scx_loader.toml".source = lib.mkIf (cfg.config != { }) (
-        settingsFormat.generate "scx_loader.toml" cfg.config
-      );
-    };
+    environment = {
+      systemPackages = [ cfg.package ] ++ cfg.schedsPackages;
+      etc = lib.mkIf (cfg.config != { }) {
+        "scx_loader.toml".source = settingsFormat.generate +"scx_loader.toml" cfg.config;
+      };
+    };
```
