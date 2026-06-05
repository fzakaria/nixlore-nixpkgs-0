From: "LukeCarrier" <LukeCarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Fri, 05 Jun 2026 21:26:11 +0000
Message-ID: <525627.c4635647418@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4635647418
X-GitHub-Login: LukeCarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't yet understand the root cause, but this appears to work around the issue for me:

```nix
let
  pnpm = pkgs.pnpm_11.overrideAttrs (_: {
    version = "11.5.2";
    src = pkgs.fetchurl {
      url = "https://registry.npmjs.org/pnpm/-/pnpm-11.5.2.tgz";
      hash = "sha256-dJ3FT709zenkFLquMsF3yoR3DT/NaciBbVea3D5qLJk=";
    };
    # On macOS arm64, Worker threads default to trackUnmanagedFds: true.
    # pnpm's graceful-fs EAGAIN retry loop causes fd churn; fd numbers get
    # recycled by libuv for internal pipes. When Workers exit, Node.js cleanup
    # closes all tracked-but-unclosed fds — which now belong to libuv internals
    # — causing a crash that presents as SIGKILL.
    # Fix: disable trackUnmanagedFds on the WorkerPool constructor.
    # See https://github.com/nodejs/node/commit/7603c7e50c
    postPatch = ''
      substituteInPlace dist/pnpm.mjs \
        --replace-fail \
          'resourceLimits: this._workerResourceLimits' \
          'resourceLimits: this._workerResourceLimits, trackUnmanagedFds: false'
    '';
  });
in
stdenv.mkDerivation (finalAttrs: {
  # snip
  pnpmDeps = fetchPnpmDeps {
    # snip
    inherit pnpm;
    # snip
  };
  # snip
}
```

Working hypothesis is that it's a combination of isaacs/node-graceful-fs#248 and isaacs/node-graceful-fs#258, and the associated pnpm workaround, but I haven't quite figured it out yet.
