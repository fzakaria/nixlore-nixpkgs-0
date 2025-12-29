From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-conduit: should default to rocksdb
Date: Mon, 29 Dec 2025 00:11:25 +0000
Message-ID: <473214.c3695162955@nixpkgs.nixlore.dev>
In-Reply-To: <473214@nixpkgs.nixlore.dev>
References: <473214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473214#issuecomment-3695162955
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like

```nix
default = if lib.versionAtLeast config.system.stateVersion "26.05" then "rocksdb" else "sqlite";
defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "26.05" then "rocksdb" else "sqlite"'';
```

Plus the accompanying release note.

If you wanted to add a warning:


```nix
  default =
    let
      defaultDb = if lib.versionAtLeast config.system.stateVersion "26.05" then "rocksdb" else "sqlite";
    in
    lib.warn ''
      Please explicitly set 'services.matrix-conduit.settings.global.database_backend' (see https://github.com/NixOS/nixpkgs/issues/473214);
      currently defaulting to "${defaultDb}."
    '' defaultDb;
  defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "26.05" then "rocksdb" else "sqlite"'';
```
