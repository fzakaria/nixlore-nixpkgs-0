From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: fix build
Date: Sun, 07 Dec 2025 14:12:54 +0000
Message-ID: <468683.c3622160655@nixpkgs.nixlore.dev>
In-Reply-To: <468683@nixpkgs.nixlore.dev>
References: <468683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468683#issuecomment-3622160655
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is messy, but the part that broke wasn't the only version check in nix.  e.g.:

```
  ++ lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") [
    json-schema-for-humans
  ];
```

This change causes nix to be built using the devenv version.  It's also now bypassing this:

```
      git = addTests "git" self.nixComponents_git.nix-everything;
```

however these tests don't seem to get passed through.
