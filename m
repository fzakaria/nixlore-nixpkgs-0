From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretalx: 2026.1.2 -> 2026.2.0
Date: Wed, 08 Jul 2026 10:36:49 +0000
Message-ID: <539406.c4913914749@nixpkgs.nixlore.dev>
In-Reply-To: <539406@nixpkgs.nixlore.dev>
References: <539406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539406#issuecomment-4913914749
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `lazy-options.json` build of `nixos-configuration-reference-manpage` for me:
```text
nix-build nixos/release.nix -A nixos-configuration-reference-manpage.x86_64-linux
...
error:
       … while evaluating attribute '"services.pretalx.settings.celery.backend"'
         at /nix/store/z04ldm4n8dpy307q68qk3is01laijajd-source/nixos/lib/make-options-doc/default.nix:167:7:
          166|       name = o.name;
          167|       value = removeAttrs o [
             |       ^
          168|         "name"
...
       error: attribute 'services' missing
       at /nix/store/z04ldm4n8dpy307q68qk3is01laijajd-source/nixos/modules/services/web-apps/pretalx.nix:280:71:
          279|               default = "redis+socket://${config.services.redis.servers.pretalx.unixSocket}?virtual_host=1";
          280|               defaultText = lib.literalExpression "redis+socket://''${config.services.redis.servers.pretalx.unixSocket}?virtual_host=1";
             |                                                                       ^
          281|               description = ''
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```
