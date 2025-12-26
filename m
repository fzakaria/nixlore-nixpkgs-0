From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 4.0.21 -> 4.0.22
Date: Fri, 26 Dec 2025 20:34:31 +0000
Message-ID: <474383.c3693338775@nixpkgs.nixlore.dev>
In-Reply-To: <474383@nixpkgs.nixlore.dev>
References: <474383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474383#issuecomment-3693338775
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please fix the problem:
```sh
emcc: error: '/nix/store/4b3bj8yv9aqh4kjdy6zlaj8sqmadgbvc-emscripten-4.0.21/share/emscripten/tools/file_packager wasm/public/module.data --from-emcc --preload wasm/assets@/' failed: [Errno 2] No such file or directory: '/nix/store/4b3bj8yv9aqh4kjdy6zlaj8sqmadgbvc-emscripten-4.0.21/share/emscripten/tools/file_packager'
```
This workaround works for me:
```nix
    (emscripten.overrideAttrs (_: {
      postInstall = ''
        mv $out/share/emscripten/tools/file_packager{.py,}
      '';
    }))
```
