From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra, ghidra-bin: 11.3.2 -> 11.4.2
Date: Fri, 25 Jul 2025 09:17:00 +0000
Message-ID: <427883.c3117030915@nixpkgs.nixlore.dev>
In-Reply-To: <427883@nixpkgs.nixlore.dev>
References: <427883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427883#issuecomment-3117030915
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this builds and runs fine on x86_64-linux.

While at it, can you please extend the `postFixup` phase with the following fix for https://github.com/NixOS/nixpkgs/issues/393241:
```
pypkg_paths=()
for dir in $out/lib/ghidra/Ghidra/Debug/*/; do
  if [ -d "$dir/pypkg/src" ]; then
    pypkg_paths+=("''${dir%/}/pypkg/src")
  fi
done

if [ ''${#pypkg_paths[@]} -gt 0 ]; then
  pypkg_string=$(IFS=:; echo "''${pypkg_paths[*]}")
  
  find $out/lib/ghidra/Ghidra/Debug/*/ -type f -name "*.sh" -exec \
    sed -i "s|^\(export PYTHONPATH=.*\):\(\\\$PYTHONPATH\)$|\1:$pypkg_string:\2|" {} \;
fi
```
The idea is to append ghidra python packages to $PYTHONPATH so it works even with symlinked environments created by `withExtensions`.

For example, the file
`$out/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/data/debugger-launchers/local-gdb.sh`
contains the line
`export PYTHONPATH=$pypathGdb:$pypathTrace:$PYTHONPATH`
which will be replaced with something like:
```
export PYTHONPATH=$pypathGdb:$pypathTrace:/nix/store/y7mbw90hjcsawl1d60l8nb26jfx6m2cb-ghidra-11.4/lib/ghidra/Ghidra/Debug/Debugger-agent-dbgeng/pypkg/src:/nix/store/y7mbw90hjcsawl1d60l8nb26jfx6m2cb-ghidra-11.4/lib/ghidra/Ghidra/Debug/Debugger-agent-drgn/pypkg/src:/nix/store/y7mbw90hjcsawl1d60l8nb26jfx6m2cb-ghidra-11.4/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/pypkg/src:/nix/store/y7mbw90hjcsawl1d60l8nb26jfx6m2cb-ghidra-11.4/lib/ghidra/Ghidra/Debug/Debugger-agent-lldb/pypkg/src:/nix/store/y7mbw90hjcsawl1d60l8nb26jfx6m2cb-ghidra-11.4/lib/ghidra/Ghidra/Debug/Debugger-rmi-trace/pypkg/src:$PYTHONPATH
```

With these changes gdb in `ghidra.withExtensions` starts normally for me (if  `programs.ghidra.gdb = true`)
