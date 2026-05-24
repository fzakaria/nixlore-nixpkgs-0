From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Sun, 24 May 2026 03:32:10 +0000
Message-ID: <519226.rc3293843244@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3255867411@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3255867411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3293843244
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    inherit (finalAttrs) src missingHashes patches;
> +    hash = "sha256-o0u9dAoo0sTEV+kjQg8TjRNAIcx8fqfk79HsDwAXriA=";
> +  };
> +
> +  postConfigure = ''
> +    cp -r ${electron.dist} electron-dist
> +    chmod u+w -R electron-dist
> +  '';

```sh
$ rg -C5 electron.dist pkgs/by-name/lo/losslesscut/
pkgs/by-name/lo/losslesscut/package.nix
48-    done
49-  '';
50-
51-  env = {
52-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
53:    ELECTRON_OVERRIDE_DIST_PATH = electron.dist;
54-    NODE_ENV = "production";
55-  };
56-
57-  strictDeps = true;
58-
--
124-    inherit (finalAttrs) src missingHashes patches;
125-    hash = "sha256-o0u9dAoo0sTEV+kjQg8TjRNAIcx8fqfk79HsDwAXriA=";
126-  };
127-
128-  postConfigure = ''
129:    cp -r ${electron.dist} electron-dist
130:    chmod u+w -R electron-dist
131-  '';
132-
133-  buildPhase = ''
134-    runHook preBuild
135-
136-    yarn build
137-
138-    yarn electron-builder \
139-      --dir \
140:      -c.electronDist=${electron.dist} \
141-      -c.electronVersion=${electron.version}
142-
143-    runHook postBuild
144-  '';
145-
```

assuming this is what you meant (?): `electron.dist` (the nix expression) is used. `electron-dist` is not.
