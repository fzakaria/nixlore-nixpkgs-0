From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Fri, 13 Nov 2026 18:08:55 +0000
Message-ID: <544039.rc4566903732@nixpkgs.nixlore.dev>
In-Reply-To: <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r4566903732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      $out/share/tabby/node_modules/macos-native-processlist \
> +      $out/share/tabby/node_modules/windows-native-registry \
> +      $out/share/tabby/node_modules/glasstron/native/*.exe \
> +      $out/share/tabby/node_modules/@serialport/bindings-cpp/prebuilds/{android,darwin,win32}* \
> +      $out/share/tabby/node_modules/russh/russh.{darwin,win32}*.node
> +
> +    # 3. Remove TypeScript source files, build configs, and sourcemaps
> +    rm -rf \

```suggestion
    rm -r \
      $out/share/tabby/node_modules/.bin \
      $out/share/tabby/node_modules/@npmcli/run-script/node_modules/.bin \
      $out/share/tabby/node_modules/node-gyp \
      $out/share/tabby/node_modules/patch-package \
      $out/share/tabby/node_modules/@types \
      $out/share/tabby/node_modules/nan

    # 2. Remove Windows/macOS-only packages and foreign prebuilds
    rm -r \
      $out/share/tabby/node_modules/@tabby-gang \
      $out/share/tabby/node_modules/macos-native-processlist \
      $out/share/tabby/node_modules/windows-native-registry \
      $out/share/tabby/node_modules/glasstron/native/*.exe \
      $out/share/tabby/node_modules/@serialport/bindings-cpp/prebuilds/{android,darwin,win32}* \
      $out/share/tabby/node_modules/russh/russh.{darwin,win32}*.node

    # 3. Remove TypeScript source files, build configs, and sourcemaps
    rm -r \
```
or does that break because permissions? ideally we want to know when paths no longer match
