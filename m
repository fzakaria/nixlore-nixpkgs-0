From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Fri, 24 Oct 2025 13:32:41 +0000
Message-ID: <454600.c3443185808@nixpkgs.nixlore.dev>
In-Reply-To: <454600@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#issuecomment-3443185808
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the interest!

I incorporated @faukah's suggestions for the package (module WIP).
Also added shell autocomplete similar to `sq` https://github.com/NixOS/nixpkgs/blob/994e3e2300d291d778fe6ddd03366619a4c4dbd8/pkgs/by-name/sq/sq/package.nix#L37-L42 as requested by @Jeansidharta 

Two things I am not happy with yet and would like some input / suggestions:

1) The output of `nylon version` is set to `Version: (devel)` as the package uses Go's [`runtime/debug:ReadBuildInfo`](https://github.com/encodeous/nylon/blob/main/cmd/utils.go) to determine its version during runtime.
I don't have enough experience with this and would be happy for any pointers on how to overwrite this value / make the buildscript set this value correctly.

2) The values of `port` and `interface` in the module are only used to punch the firewall, but not for configuring nylon itself. My proposal is to add all possible configurations usually specified in the `node.yml` as module options, and then create the fitting `node.yaml` from that and commit it to the nix store. 
The issue here is that we don't want any secrets in nix store, and nylon itself does not allow to specify any options as cli parameters.
I see two potential solutions:
  a) Convince the nylon guys to allow parameters to the `run` command, overwriting values from the node config.
  b) Make the systemd service smarter and make it merge the runtime config (secrets) and nix store config. 
  
Any feedback is welcome!
