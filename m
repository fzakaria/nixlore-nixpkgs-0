From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Sat, 14 Feb 2026 10:06:10 +0000
Message-ID: <483141.c3901618779@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3901618779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samuela!
Last thing would be to handle the failures on the other platforms. One solution is to simply disable them, adding the relevant comments for context:
```nix
meta = {
  ...
  badPlatforms = [
    # ERROR: /build/output/external/local_config_cc/BUILD: no such target
    # '@@local_config_cc//:cc-compiler-k8': target 'cc-compiler-k8' not declared in package ''
    # defined by /build/output/external/local_config_cc/BUILD
    "aarch64-linux"

    # Bazel fails to build on darwin:
    # ERROR: no such package '@@bazel_tools~xcode_configure_extension~local_config_xcode//':
    # BUILD file not found in directory '' of external repository @@bazel_tools~xcode_configure_extension~local_config_xcode.
    # Add a BUILD file to a directory to mark it as a package.
    lib.systems.inspect.patterns.isDarwin
  ];
};
```

Finally, squash all your commits into one.
Then we should be good to merge!
