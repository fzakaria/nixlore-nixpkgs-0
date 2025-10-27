From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: expose a `postgresql.callPackage` function
Date: Mon, 27 Oct 2025 14:25:52 +0000
Message-ID: <456212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456212
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

I have defined a package for a new extension in postgresql and I'd like to use it with postgresql.

While postgresql defines a `withPackage` attribute, I can only use extensions that are already been defined in nixpkgs, not custom-made extension.

What I'd like to do is something like:

```nix
let my_postgres = pkgs.postgresql.withPackages(ps: [
     # list of existing extensions
     ps.postgis
     ps.pgvector
     # my custom, local, extensions
     # or postgres.callPackage?
     (ps.callPackage (import ./my-custom-pg-extension-derivation.nix) {})
]);
```

# Possible solution

Expose the internally used `callPackage`, either in ps argument or in postgresql property directly (I don't know what's best).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456212
