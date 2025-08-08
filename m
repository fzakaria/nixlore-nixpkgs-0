From: "ben-krieger" <ben-krieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: fetch submodules fails when server does not support depth 1
Date: Fri, 08 Aug 2025 16:08:29 +0000
Message-ID: <432039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432039
X-GitHub-Login: ben-krieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/build-support/fetchgit/nix-prefetch-git`, there is the function:

```bash
# Update submodules
init_submodules(){
    # shallow with leaveDotGit will change hashes
    [[ -z "$deepClone" ]] && [[ -z "$leaveDotGit" ]] && \
    clean_git submodule update --init --recursive --checkout -j ${NIX_BUILD_CORES:-1} --progress --depth 1 || \
    clean_git submodule update --init --recursive --checkout -j ${NIX_BUILD_CORES:-1} --progress
}
```

This function is called when `fetchSubmodules = true` (but `deepClone = false`).

However, the submodule fetch retry can fail. Using `git v2.50.1`, this fails:

```console
➤ git clone git@github.com:russdill/tunsocks.git && cd tunsocks
Cloning into 'tunsocks'...
remote: Enumerating objects: 276, done.
remote: Counting objects: 100% (2/2), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 276 (delta 0), reused 1 (delta 0), pack-reused 274 (from 1)
Receiving objects: 100% (276/276), 77.80 KiB | 2.29 MiB/s, done.
Resolving deltas: 100% (158/158), done.

➤ git submodule update --init --depth 1
Submodule 'eth_udp' (https://github.com/russdill/eth_udp.git) registered for path 'eth_udp'
Submodule 'lwip' (git://git.sv.gnu.org/lwip.git) registered for path 'lwip'
Submodule 'lwip-libevent' (https://github.com/russdill/lwip-libevent.git) registered for path 'lwip-libevent'
Submodule 'lwip-nat' (https://github.com/russdill/lwip-nat.git) registered for path 'lwip-nat'
Submodule 'lwip-udhcpd' (https://github.com/russdill/lwip-udhcpd.git) registered for path 'lwip-udhcpd'
Cloning into '/home/ben/tmp/tunsocks/eth_udp'...
Cloning into '/home/ben/tmp/tunsocks/lwip'...
Cloning into '/home/ben/tmp/tunsocks/lwip-libevent'...
Cloning into '/home/ben/tmp/tunsocks/lwip-nat'...
Cloning into '/home/ben/tmp/tunsocks/lwip-udhcpd'...
Submodule path 'eth_udp': checked out 'ec1c7e04f40d88b92c335e620d9a735c220b4b44'
remote: Total 0 (delta 0), reused 0 (delta 0)
error: Server does not allow request for unadvertised object 832490eec8ca35bad435fec104512cfbdaf994bf
fatal: Fetched in submodule path 'lwip', but it did not contain 832490eec8ca35bad435fec104512cfbdaf994bf. Direct fetching of that commit failed.

➤ git submodule update --init
error: Server does not allow request for unadvertised object 832490eec8ca35bad435fec104512cfbdaf994bf
fatal: Fetched in submodule path 'lwip', but it did not contain 832490eec8ca35bad435fec104512cfbdaf994bf. Direct fetching of that commit failed.
```

Even deiniting the submodules before retrying fails:

```console
➤ git submodule deinit -f --all
Cleared directory 'eth_udp'
Submodule 'eth_udp' (https://github.com/russdill/eth_udp.git) unregistered for path 'eth_udp'
Cleared directory 'lwip'
Submodule 'lwip' (git://git.sv.gnu.org/lwip.git) unregistered for path 'lwip'
Cleared directory 'lwip-libevent'
Submodule 'lwip-libevent' (https://github.com/russdill/lwip-libevent.git) unregistered for path 'lwip-libevent'
Cleared directory 'lwip-nat'
Submodule 'lwip-nat' (https://github.com/russdill/lwip-nat.git) unregistered for path 'lwip-nat'
Cleared directory 'lwip-udhcpd'
Submodule 'lwip-udhcpd' (https://github.com/russdill/lwip-udhcpd.git) unregistered for path 'lwip-udhcpd'

➤ git submodule update --init
Submodule 'eth_udp' (https://github.com/russdill/eth_udp.git) registered for path 'eth_udp'
Submodule 'lwip' (git://git.sv.gnu.org/lwip.git) registered for path 'lwip'
Submodule 'lwip-libevent' (https://github.com/russdill/lwip-libevent.git) registered for path 'lwip-libevent'
Submodule 'lwip-nat' (https://github.com/russdill/lwip-nat.git) registered for path 'lwip-nat'
Submodule 'lwip-udhcpd' (https://github.com/russdill/lwip-udhcpd.git) registered for path 'lwip-udhcpd'
Submodule path 'eth_udp': checked out 'ec1c7e04f40d88b92c335e620d9a735c220b4b44'
error: Server does not allow request for unadvertised object 832490eec8ca35bad435fec104512cfbdaf994bf
fatal: Fetched in submodule path 'lwip', but it did not contain 832490eec8ca35bad435fec104512cfbdaf994bf. Direct fetching of that commit failed.
```

The only solution I have found is to remove the `.git/modules` directory between retries:

```console
➤ git submodule deinit -f --all && rm -rf .git/modules
Cleared directory 'eth_udp'
Submodule 'eth_udp' (https://github.com/russdill/eth_udp.git) unregistered for path 'eth_udp'
Cleared directory 'lwip'
Submodule 'lwip' (git://git.sv.gnu.org/lwip.git) unregistered for path 'lwip'
Cleared directory 'lwip-libevent'
Submodule 'lwip-libevent' (https://github.com/russdill/lwip-libevent.git) unregistered for path 'lwip-libevent'
Cleared directory 'lwip-nat'
Submodule 'lwip-nat' (https://github.com/russdill/lwip-nat.git) unregistered for path 'lwip-nat'
Cleared directory 'lwip-udhcpd'
Submodule 'lwip-udhcpd' (https://github.com/russdill/lwip-udhcpd.git) unregistered for path 'lwip-udhcpd'

➤ git submodule update --init
Submodule 'eth_udp' (https://github.com/russdill/eth_udp.git) registered for path 'eth_udp'
Submodule 'lwip' (git://git.sv.gnu.org/lwip.git) registered for path 'lwip'
Submodule 'lwip-libevent' (https://github.com/russdill/lwip-libevent.git) registered for path 'lwip-libevent'
Submodule 'lwip-nat' (https://github.com/russdill/lwip-nat.git) registered for path 'lwip-nat'
Submodule 'lwip-udhcpd' (https://github.com/russdill/lwip-udhcpd.git) registered for path 'lwip-udhcpd'
Cloning into '/home/ben/tmp/tunsocks/eth_udp'...
Cloning into '/home/ben/tmp/tunsocks/lwip'...
Cloning into '/home/ben/tmp/tunsocks/lwip-libevent'...
Cloning into '/home/ben/tmp/tunsocks/lwip-nat'...
Cloning into '/home/ben/tmp/tunsocks/lwip-udhcpd'...
Submodule path 'eth_udp': checked out 'ec1c7e04f40d88b92c335e620d9a735c220b4b44'
Submodule path 'lwip': checked out '832490eec8ca35bad435fec104512cfbdaf994bf'
Submodule path 'lwip-libevent': checked out '775be669e08c84eec998b65ce94a3adcf041f8c4'
Submodule path 'lwip-nat': checked out 'e724975569f04c2ea611f3ce5d8d31050c822478'
Submodule path 'lwip-udhcpd': checked out 'f85de3a623dafc02bfe3aa963d21c5a4c8bbb251'
```

---

Here is an example flake where `nix build` fails:

```
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    packages = with pkgs; {
      "${system}".default = stdenv.mkDerivation {
        name = "tunsocks";
        src = fetchFromGitHub {
          owner = "russdill";
          repo = "tunsocks";
          rev = "4e4ff8682053412145930b8daf2c55d357cf1e44";
          hash = "sha256-9d8GLPhjIG2DvQx0Gvf4yRVYX/r/P8AkqrtsXZpB6Jw=";
          fetchSubmodules = true;
        };
        nativeBuildInputs = [autoreconfHook];
        buildInputs = [libevent];
        strictDeps = true;
        meta = {
          homepage = "https://github.com/russdill/tunsocks";
          description = "User-level IP forwarding, SOCKS proxy, and HTTP proxy for VPNs that provide tun-like interface";
          license = with lib.licenses; [bsd3];
          mainProgram = "tunsocks";
          platforms = [system];
        };
      };
    };
  };
}
```

The **workaround** is to set:

```
fetchFromGitHub {
  ...
  hash = "NEW_HASH";
  deepClone = true;
}
```

---

I'm not sure if the root cause is a bug in git or whether I should open a PR to delete `.git/modules` between retries in `fetchgit/nix-prefetch-git`. I'm opening this issue to request feedback on how to proceed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432039
