From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Thu, 20 Aug 2026 07:20:03 +0000
Message-ID: <503858.rc3819424282@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3819424282
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,24 @@
> [...]
> +
> +Nix stores every file in clear text in the nix store. There is no
> +encrypted sub-path. This means one should never reference secrets by
> +using the path syntax `${./path/to/a/file}` as that file's content is
> +stored in the nix store.
> +
> +Secrets should instead be referenced with a path string
> +`"/path/to/a/file"` with modules providing options accepting the

Sorry, maybe not that related, but I thought the recommended way in this case is to use [externalPath](https://nixos.org/manual/nixos/stable/#sec-option-types-basic). Is the other way around? Should we prefer string over `externalPath` for secrets stored in a path?
