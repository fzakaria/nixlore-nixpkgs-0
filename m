From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-{tar,login,hostname}: init
Date: Sat, 17 Jan 2026 22:32:01 +0000
Message-ID: <478872.rc2701755945@nixpkgs.nixlore.dev>
In-Reply-To: <478872.rc2701575571@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev> <478872.rc2701575571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872#discussion_r2701755945
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uutils-hostname";

```
~ $ hostname --help      Display or set the system's host name.         
Usage: hostname [OPTION]... [HOSTNAME]

Arguments:
  [host]

Options:
  -d, --domain
          Display the name of the DNS domain if
          possible
  -i, --ip-address
          Display the network address(es) of
          the host
  -f, --fqdn
          Display the FQDN (Fully Qualified
          Domain Name) (default)
  -s, --short
          Display the short hostname (the
          portion before the first dot) if
          possible
  -h, --help
          Print help
  -V, --version
          Print version
~ $ /nix/store/hzlfzxpc5gvccbakni110ik2im9642wk-uutils-hostname-0.0.1-unstable-2026-01-08/bin/hostname --help
show or set the system's host name

Usage: /nix/store/hzlfzxpc5gvccbakni110ik2im9642wk-uutils-hostname-0.0.1-unstable-2026-01-08/bin/hostname [-a|--alias|-d|--domain|-f|--fqdn|--long|-A|--all-fqdns|-i|--ip-address|-I|--all-ip-addresses|-s|--short|-y|--yp|--nis]
       /nix/store/hzlfzxpc5gvccbakni110ik2im9642wk-uutils-hostname-0.0.1-unstable-2026-01-08/bin/hostname [-b|--boot] {-F filename|--file filename|hostname}
       /nix/store/hzlfzxpc5gvccbakni110ik2im9642wk-uutils-hostname-0.0.1-unstable-2026-01-08/bin/hostname {-h|--help}
       /nix/store/hzlfzxpc5gvccbakni110ik2im9642wk-uutils-hostname-0.0.1-unstable-2026-01-08/bin/hostname {-V|--version}

Arguments:
  [hostname]

Options:
  -a, --alias
          alias names
  -d, --domain
          DNS domain name
  -f, --fqdn
          long host name (FQDN) [aliases:
          --long]
  -A, --all-fqdns
          all long host names (FQDNs)
  -i, --ip-address
          addresses for the host name
  -I, --all-ip-addresses
          all addresses for the host
  -s, --short
          short host name
  -y, --yp
          NIS/YP domain name [aliases: --nis]
  -b, --boot
          set default hostname if none
          available
  -F, --file <filename>
          read host name or NIS domain name
          from given file
  -h, --help
          Print help
  -V, --version
          Print version
```
This currently includes more features.
