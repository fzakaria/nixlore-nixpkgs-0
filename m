From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-1.125.1
Date: Mon, 22 Jun 2026 05:48:59 +0000
Message-ID: <534149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534149
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nixpkgs.overlays = [
...
(
final: prev: {
vscode = prev.vscode.overrideAttrs (_: rec {
version = "1.125.0";
plat = "linux-x64";
archive_fmt = "tar.gz";
pname = "vscode";
src = prev.fetchurl {
url = "https://vscode.download.prss.microsoft.com/dbazure/download/stable/fcf604774b9f2674b473065736ee75077e256353/code-stable-x64-1781859485.tar.gz";
sha256 = "sha256-EZ3WDviY6hQJ+wFgq5UI6gn4rmxB0wWLk2rrAH4qsiM=";
name = "VSCode_${version}_${plat}.${archive_fmt}";
};
});
}
)
];
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/0hsa1fk3fhbww3il0r8n4hk866lizm5h-vscode-1.125.0.drv'...
error: Cannot build '/nix/store/0hsa1fk3fhbww3il0r8n4hk866lizm5h-vscode-1.125.0.drv'.
Reason: builder failed with exit code 1.
Output paths:
/nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0
Last 25 log lines:
>     libgcc_s.so.1 -> found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
> setting RPATH to: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib:/nix/store/f9zsbigij2k503m6s2yqhw9pqyzhcd68-webkitgtk-2.52.4+abi=4.1/lib
> searching for dependencies of /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node
>     libX11.so.6 -> found: /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib
>     libXtst.so.6 -> not found!
>     libjpeg.so.8 -> not found!
>     libpng16.so.16 -> found: /nix/store/vqyqaaar0dvcdbmzsap60r96n1va0idd-libpng-apng-1.6.56/lib
>     libgio-2.0.so.0 -> found: /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib
>     libgobject-2.0.so.0 -> found: /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib
>     libglib-2.0.so.0 -> found: /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib
>     libpipewire-0.3.so.0 -> not found!
>     libei.so.1 -> not found!
>     libstdc++.so.6 -> found: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib
>     libgcc_s.so.1 -> found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
> setting RPATH to: /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib:/nix/store/vqyqaaar0dvcdbmzsap60r96n1va0idd-libpng-apng-1.6.56/lib:/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib:/nix/store/f9zsbigij2k503m6s2yqhw9pqyzhcd68-webkitgtk-2.52.4+abi=4.1/lib
> searching for dependencies of /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
>     libgcc_s.so.1 -> found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
> setting RPATH to: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib:/nix/store/f9zsbigij2k503m6s2yqhw9pqyzhcd68-webkitgtk-2.52.4+abi=4.1/lib
> auto-patchelf: 4 dependencies could not be satisfied
> error: auto-patchelf could not satisfy dependency libXtst.so.6 wanted by /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node
> error: auto-patchelf could not satisfy dependency libjpeg.so.8 wanted by /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node
> error: auto-patchelf could not satisfy dependency libpipewire-0.3.so.0 wanted by /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node
> error: auto-patchelf could not satisfy dependency libei.so.1 wanted by /nix/store/p1b65q4jnhkrjarvc58j59mpbajdbm55-vscode-1.125.0/lib/vscode/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node
> auto-patchelf failed to find all the required dependencies.
> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
For full logs, run:
nix log /nix/store/0hsa1fk3fhbww3il0r8n4hk866lizm5h-vscode-1.125.0.drv
```


### Additional context

[vscode-1.125.0-build.log](https://github.com/user-attachments/files/29191683/vscode-1.125.0-build.log)

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260622.020d752`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/k81fsbwbxgr8a4zp3dy3gdcxx0m39l4z-source`


### Notify maintainers
@eadwu
@bobby285271
@johnrtitor
@jefflabonte
@wetrustinprize
@oenu
@yuannan


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534149
