From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not included .a files of libtorch
Date: Mon, 30 Mar 2026 13:20:08 +0000
Message-ID: <504993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504993
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b7d5645cfeacb7dbfe667e769aeda9a3d8fee614/pkgs/development/libraries/science/math/libtorch/bin.nix#L56

There is any reason to not include .a files of libtorch on Linux platform?

```
> nix eval nixpkgs#stdenv.hostPlatform.extensions.sharedLibrary                                                                                                                                               
".so"
```

Maybe add another `install` below with
```
install -Dm755 -t $out/lib lib/*${stdenv.hostPlatform.extensions.staticLibrary}* 
```

Or better approach, because .a is only requires for `dev`, but `dev` only includes the `include` directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504993
