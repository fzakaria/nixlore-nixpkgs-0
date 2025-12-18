From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Unclear how to build dockerTools examples
Date: Thu, 18 Dec 2025 15:00:05 +0000
Message-ID: <472059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472059
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dockerTools documentation](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-dockerTools) in Nixpkgs manual has quite a few examples, but it's unclear how to build them. For example, here is the very first _Example 341. Building a Docker image_:

```nix
{
  dockerTools,
  buildEnv,
  redis,
}:
dockerTools.buildImage {
  name = "redis";
  tag = "latest";

  copyToRoot = buildEnv {
    name = "image-root";
    paths = [ redis ];
    pathsToLink = [ "/bin" ];
  };

  runAsRoot = ''
    mkdir -p /data
  '';

  config = {
    Cmd = [ "/bin/redis-server" ];
    WorkingDir = "/data";
    Volumes = {
      "/data" = { };
    };
  };
}
```

Which is immediately followed with the build transcript that starts with:

```
$ nix-build
(some output removed for clarity)
```

However, when I try to put the example text into `default.nix` and run `nix-build`, it fails miserably:

```
$ nix-build
error: cannot evaluate a function that has an argument without a value ('dockerTools')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at REDACTED/docker-redis/default.nix:2:3:
            1| {
            2|   dockerTools,
             |   ^
            3|   buildEnv,
```

So this example (and other examples that have the same structure) is either broken, or (more likely) intended to be built in a different, but unspecified, way (probably wrapped with `pkgs.callPackage` or something - I don't write Nix packages often enough to be able to immediately reconstruct the necessary syntax).

(For the reference, I tried this on 25.05.812676.c2448301fb85 and on 25.11.1056.d9bc5c7dceb3.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472059
