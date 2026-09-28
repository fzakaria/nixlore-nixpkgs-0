From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.nixConf: deduplicate list values
Date: Mon, 28 Sep 2026 20:44:05 +0000
Message-ID: <566881.c5878168457@nixpkgs.nixlore.dev>
In-Reply-To: <566881@nixpkgs.nixlore.dev>
References: <566881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566881#issuecomment-5878168457
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint!

I don't think `formats.nixConf` should change the values it's given, though. It's used outside NixOS as well, it deliberately leaves out list types, and Nix already treats `root` `root` `alice` the same as `root` `alice`.

I agree it would be safe to implement it from a nix perspective.

The duplicate `root` comes from `nixos/modules/config/nix.nix`, where "root" is added in `config` but isn't mentioned anywhere in the option docs, and the `trusted-users` example itself includes `"root"`.
I'd suggest fixing it there instead: remove `"root"` from the example and note in the description that it is always included see #568009

(or deduplicate with `apply = lib.unique` if you really want to).

e.g:
```
  trusted-users = mkOption {
    type = types.listOf types.str;
    apply = lib.unique;
  ...
```

deduplication will hardly work with `==` and `toString` comparisons for lists. it will be very specific to the options itself.

Your solution still has the possibility to create duplicates:

in `nix repl` e.g:
```
lib = import ./lib
f = v: toString (lib.unique v)
f [ ./lib (toString ./lib) ]
# or
f [ [ "a" "b" ] "a" [ "b" ] ]
```
this output to me:
`"/home/user/code/system-installs/nixpkgs/lib /home/user/code/system-installs/nixpkgs/lib"`
