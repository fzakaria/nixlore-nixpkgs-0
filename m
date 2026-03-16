From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using `security.dhparams` via `sslDhparam = true`
Date: Mon, 16 Mar 2026 20:28:53 +0000
Message-ID: <452972.c4070408583@nixpkgs.nixlore.dev>
In-Reply-To: <452972@nixpkgs.nixlore.dev>
References: <452972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452972#issuecomment-4070408583
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case someone else runs into this, this seems to cause an infinite recursion when used in a NixOS module that uses mixins-nginx from srvos:

Not just with srvos, this breaks for **everyone** that has statements

```nix
services.nginx.sslDhparam = config.security.dhparams.params.nginx.path;
security.dhparams.params.nginx = { };
```

in their nixos configuration.. and will break with unrecognizable recursion error for all people in the future attempting this construct.
For newbies passing by; This is because the mkIf condition requires `config.services.nginx.sslDhparam` to evaluate creating/setting `config.security.dhparams.params.nginx`, which in turn must be materialized to assign to `config.services.nginx.sslDhparam` => recursion.

The nixos options contract got a new footgun with this change. (@SuperSandro2000)
~~In my opinion this PR has to finalize with a redesign of security.dhparams.params (maybe adding .enable is enough?).~~
