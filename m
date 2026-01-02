From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 02 Jan 2026 23:58:09 +0000
Message-ID: <475201.c3706495746@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3706495746
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build -I nixpkgs=$PWD -A drupal -vv --option substitute false` on my local, and the log from that is attached:

[nix-build-composer.txt](https://github.com/user-attachments/files/24412861/nix-build-composer.txt)

I don't see any lines saying `The "composer/installers" plugin was not loaded as plugins are disabled.` There are these lines, which seem to indicate plugins are enabled:

```
  - Installing drupal/core-composer-scaffold (11.3.1): Mirroring from composer/Plugin/Scaffold
  - Installing drupal/core-project-message (11.3.1): Mirroring from composer/Plugin/ProjectMessage
  - Installing drupal/core-recipe-unpack (11.3.1): Mirroring from composer/Plugin/RecipeUnpack
  - Installing drupal/core-vendor-hardening (11.3.1): Mirroring from composer/Plugin/VendorHardening
```

Should I be using a different command when building Drupal?
