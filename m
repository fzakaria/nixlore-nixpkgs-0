From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:31:49 +0000
Message-ID: <552946.rc4502496973@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502496973
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      default = "jellystat";
> +      description = "Group under which Jellystat runs.";
> +    };
> +
> +    settings = {

If we make `settings` an option of type `submodule` we can let users add their own. I think we should seriously consider using the env vars as keys as it maps directly to what users will read in the docs and also it means this settings can be directly translated to the env option.

The `freeFormType` should keep non-pre-defined options as strings and then we have the pre-defined options that already had defaults here with nice type validation.

Now users could add extra env vars that are later added (or not pre-defined here) without needing to modify the `environment` of the module (which we can remove that as well).

Further, I would recommend reviewing these settings and removing all but the most important/required/often modified ones. That gives us less to maintain if things change, simplifies the module, and just generally makes life easier.
```nix
settings = lib.mkOption {
  type = lib.types.submodule {
    freeformType = lib.types.attrsOf lib.types.str;

    options = {
      JS_PORT = lib.mkOption {
        default = 3000;
        description = "Port Jellystat listens on (JS_PORT).";
      };

      JS_LISTEN_IP = lib.mkOption {
        type = lib.types.str;
        default = "0.0.0.0";
        description = "<a good description>";
      };
    };
  };
}
```
then later in the systemd unit `environment = lib.mapAttrs (_: toString) cfg.settings;`
