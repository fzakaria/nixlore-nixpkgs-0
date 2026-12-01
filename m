From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Tue, 01 Dec 2026 03:02:40 +0000
Message-ID: <570031.rc4748668891@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4657556632@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4657556632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4748668891
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

The dependent package I was planning on using this for is [feetech_ros2_driver](https://github.com/ros-physical-ai/feetech_ros2_driver) provisioned through the [nix-ros-overlay](https://github.com/lopsided98/nix-ros-overlay). It's not strictly speaking a nix package. The way the overlay works is that you don't add the package explicitly but rather the expressions are generated from upstream sources. The expression for the package can exist without all dependencies being satisfied. I was able to successfully build the package with libserial as a dependency, and fail to evaluate its expression without it. To illustrate this point, here is a flake:

```
{
  inputs = {
    nix-ros-overlay.url = "github:lopsided98/nix-ros-overlay/master";
    nixpkgs.follows = "nix-ros-overlay/nixpkgs";
    libserial-pr = {
      url = "github:BugsAplenty/nixpkgs/62035dbc86803d455f12135a150dd2468cce2a36";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, nix-ros-overlay, libserial-pr }:
    let
      system = "x86_64-linux";

      libserial = final: prev: {
        libserial = final.callPackage
          "${libserial-pr}/pkgs/by-name/li/libserial/package.nix" { };
        # the overlay leaves this unresolved; point it at the package
        "_unresolved_libserial-dev" = final.libserial;
      };

      pkgsFor = extra: import nixpkgs {
        inherit system;
        overlays = extra ++ [ nix-ros-overlay.overlays.default ];
      };
    in
    {
      packages.${system} = {
        plain = (pkgsFor [ ]).rosPackages.jazzy.feetech-ros2-driver;
        with-libserial = (pkgsFor [ libserial ]).rosPackages.jazzy.feetech-ros2-driver;
      };
    };
}
```

Running `nix build path:.#plain` will yield a failure, whereas `nix build path:.#with-libserial` will complete successfully. 

With that being said, I've removed the test and all of its machinery.
