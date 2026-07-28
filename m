From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Tue, 28 Jul 2026 17:31:01 +0000
Message-ID: <535595.rc3667818559@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.82500abba942@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.82500abba942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3667818559
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix

GitLab 19 requires PostgreSQL 17 as [minimum supported PostgreSQL release](https://docs.gitlab.com/install/requirements/#supported-versions).

I've made the assertion sightly more complicated in order to catch the case where module users would pin the gitlab packages to the former release.

```nix
{
  assertions =
    map
      (x: {
        assertion =
          lib.versions.major (lib.getVersion cfg.packages.gitlab) == x.gitlabMajorVersion
          -> lib.versionAtLeast (lib.getVersion postgresqlPackage) x.requiresMinimumPostgres;
        message = "PostgreSQL >= ${x.requiresMinimumPostgres} is required to run GitLab ${x.gitlabMajorVersion}. Follow the instructions in the manual section for upgrading PostgreSQL here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading";
      })
      [
        {
          gitlabMajorVersion = "18";
          requiresMinimumPostgres = "16";
        }
        {
          gitlabMajorVersion = "19";
          requiresMinimumPostgres = "17";
        }
      ];
}
```
