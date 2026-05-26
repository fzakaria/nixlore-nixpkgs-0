From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 16:23:50 +0000
Message-ID: <492722.rc3305276104@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297093994@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297093994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305276104
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -23,6 +23,8 @@
>    no longer sets `programs.pqos-wrapper.enable = true`
>    as the corresponding module has been deleted.
>  
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

oh! what about `default = lib.warn "warn message" []`?
```nix
nix-repl> (nixos ({options,...}: {services.guix.substituters.authorizedKeys=options.services.guix.substituters.authorizedKeys.default++[./nonguix.pub];})).config.services.guix.substituters.authorizedKeys
evaluation warning: nope (keys)
[
  /home/acid/.local/src/nixpkgs/nonguix.pub
  "/nix/store/99hfbrrv2n9y85vgyks06s02dcv67n29-guix-1.5.0/share/guix/ci.guix.gnu.org.pub"
  "/nix/store/99hfbrrv2n9y85vgyks06s02dcv67n29-guix-1.5.0/share/guix/bordeaux.guix.gnu.org.pub"
]

nix-repl> (nixos {services.guix.substituters.authorizedKeys=[./nonguix.pub];}).config.services.guix.substituters.authorizedKeys
[
  /home/acid/.local/src/nixpkgs/nonguix.pub
  "/nix/store/99hfbrrv2n9y85vgyks06s02dcv67n29-guix-1.5.0/share/guix/ci.guix.gnu.org.pub"
  "/nix/store/99hfbrrv2n9y85vgyks06s02dcv67n29-guix-1.5.0/share/guix/bordeaux.guix.gnu.org.pub"
]
```

only gets evaluated when `options...default` is accessed

(will come up with a better message later)
