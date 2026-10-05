From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.10.1 -> 0.11.2
Date: Mon, 05 Oct 2026 11:31:09 +0000
Message-ID: <566927.c5993563240@nixpkgs.nixlore.dev>
In-Reply-To: <566927@nixpkgs.nixlore.dev>
References: <566927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566927#issuecomment-5993563240
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on Linux at `dd1a19dc` (0.12.0):

```
Builder called die: Cannot wrap '$out/bin/fastpotify' because it does not exist
```

Upstream dropped the `fastpotify` compatibility binary in v0.12.0: `Cargo.toml` in v0.10.1/v0.10.2 has a second `[[bin]] name = "fastpotify"`, while v0.12.0 only has `[[bin]] name = "spotifast"`. The `wrapProgram $out/bin/fastpotify` call in `postFixup` therefore needs to be removed:

```diff
   postFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapProgram $out/bin/fastpotify \
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
       wrapProgram $out/bin/spotifast \
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
     ''
```

With this change `nix build .#spotifast` succeeds on x86_64-linux. The earlier green `nixpkgs-review` results were for the 0.10.2-era commits (before the force-push to 0.12.0), so this was not caught.

@Cleboost Please review this
