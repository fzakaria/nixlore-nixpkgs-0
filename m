From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 19:23:14 +0000
Message-ID: <448889.rc2408108397@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2408108397
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +      {
> +        serversList = ''
> +          function get_servers() {
> +            return ${builtins.toJSON cfg.frontend.servers}
> +          }
> +          function override_settings () {
> +          ${lib.pipe cfg.frontend.settings [
> +            (lib.mapAttrs (name: val: "  s.setParameter(\"${lib.escape [ "\"" ] name}\",${mapValue val});"))

I'm confused about how `mapValue` is being used both for generating toml and for generating javascript. Why not use `builtins.toJSON` here instead?

```suggestion
(lib.mapAttrs (name: val: "  s.setParameter(${builtins.toJSON name},${builtins.toJSON val});"))
```
