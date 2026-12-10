From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: broken and painful upgrades, gitlab has to be made available as multiple versioned packages?
Date: Thu, 10 Dec 2026 12:30:25 +0000
Message-ID: <599697.c7586060654@nixpkgs.nixlore.dev>
In-Reply-To: <599697@nixpkgs.nixlore.dev>
References: <599697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599697#issuecomment-7586060654
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210123025.Tz9gkp1pRjhBcTgguFhOBJT9v3a3i4xWBpOSpqtxYI4@z>

Since how we are currently packaging it is unsupported by upsteam, it might lead to data corruption.

It seems a lot like Nextcloud where we do use multiple packages for upgrades:

```
evaluation warning: A legacy Nextcloud install (from before NixOS 26.11) may be installed.

                    After nextcloud33 is installed successfully, you can safely upgrade
                    to 34. The latest version available is Nextcloud35.

                    Please note that Nextcloud doesn't support upgrades across multiple major versions
                    (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).

                    The package can be upgraded by explicitly declaring the service-option
                    `services.nextcloud.package`.
evaluation warning: A legacy Nextcloud install (from before NixOS 26.11) may be installed.

                    After nextcloud34 is installed successfully, you can safely upgrade
                    to 35. The latest version available is Nextcloud35.

                    Please note that Nextcloud doesn't support upgrades across multiple major versions
                    (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).

                    The package can be upgraded by explicitly declaring the service-option
                    `services.nextcloud.package`.
```

As a workaround for now I include this `gitlab-pinned.nix` in my flake where I had GPT6.2 help me find the right intermediary  `gitlabRevision` and `gitlabVersion` strings for upgrade.

````
{ pkgs, ... }:

let
  gitlabRevision = "5ee8c8ebd0aa0681685481c958f18d2c189715e5";
  gitlabVersion = "19.2.4";
  #gitlabRevision = "3c1b4aef12b6d7161428c0a4caf721a9ebc69277";
  #gitlabVersion = "19.5.9";

  gitlabNixpkgs = builtins.getFlake
    "github:NixOS/nixpkgs/${gitlabRevision}";

  gitlabPkgs =
    gitlabNixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  services.gitlab = {
    packages = {
      gitlab = gitlabPkgs.gitlab;
      gitaly = gitlabPkgs.gitaly;
      gitlab-shell = gitlabPkgs.gitlab-shell;
      gitlab-workhorse = gitlabPkgs.gitlab-workhorse;
      pages = gitlabPkgs.gitlab-pages;
    };

    extraEnv.BUNDLER_VERSION = gitlabPkgs.bundler.version;
  };

  assertions = [
    {
      assertion = gitlabPkgs.gitlab.version == gitlabVersion;
      message = "Expected GitLab version ${gitlabVersion}.";
    }
  ];
}
````

Of course if somebody is not aware of the issue and just declares gitlab declaratively then that might lead to corruption again. But I don't see another way if you don't want to maintain this package, except maybe remove the package altogether.
