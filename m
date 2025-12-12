From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Fri, 12 Dec 2025 13:55:52 +0000
Message-ID: <470137.rc2614296908@nixpkgs.nixlore.dev>
In-Reply-To: <470137.rc2614275543@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev> <470137.rc2614275543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#discussion_r2614296908
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
> @@ -0,0 +1,105 @@
> [...]
> +    {
> +      networking.useDHCP = false;
> +
> +      networking.interfaces = lib.mkForce { };
> +
> +      environment.systemPackages = [
> +        (pkgs.writeShellScriptBin "util-linux-test" ''
> +          source ${util-linux-with-check.inputDerivation}

Hehe, in this case using `runInLinuxVM` is now more difficult, because `util-linux` tests expect a fully running and configured Linux distro (e.g. stuff in `/etc`, an actual init as pid1, etc).

I tried to get it to work in `runInLinuxVM` first, but the amount of imperative setup needed to make it work was quite large.

I also tried to make the test suite run outside of the derivation build (by passing it `--use-system-commands`), but that would require a separate derivation that provides all the "testing" executables, and it's tricky to get right. It would be less nasty than this, but also more fragile (e.g. in case they change the testing setup in the future).
