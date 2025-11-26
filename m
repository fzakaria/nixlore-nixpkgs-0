From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovn - awk: command not found
Date: Wed, 26 Nov 2025 13:18:47 +0000
Message-ID: <464825.c3581291867@nixpkgs.nixlore.dev>
In-Reply-To: <464825@nixpkgs.nixlore.dev>
References: <464825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464825#issuecomment-3581291867
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can easily write a patch yourself for adding `gawk`. You need something like:
> 
> ```
> stdenv.mkDerivation rec {
>   pname = "ovn";
>   version = "25.03.1";
>   # ... other attributes
>   buildInputs = [
>     # Add gawk here 
>     gawk
> ```
> 
> Test a similar change on your machine by modifying a local checkout of nixpkgs and then send a PR when you get it to work. Ask an LLM to help you, if needed.

Adding runtime required binaries to `buildInputs` does not cause the scripts to be patched or wrapped with them. (Excluding shebangs if patchShebangs is used). Did you just paste something from an LLM without checking?




> ovn-lib: line 167: awk: command not found

The script has to be wrapped, or the awk usage made a absolute path with `subsituteInPlace`

Additionally OP can work around it now with
```
systemd.services.ovn-northd.path = [ pkgs.gawk ]; 
systemd.services.ovn-central.path = [ pkgs.gawk ];
```

https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.path&query=systemd.services+path
