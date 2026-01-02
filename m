From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 02 Jan 2026 21:52:22 +0000
Message-ID: <475201.c3706285767@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3706285767
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing Drupal, I get:

```
The "composer/installers" plugin was not loaded as plugins are disabled.
  - Installing drupal/core-composer-scaffold (11.3.1): Mirroring from composer/Plugin/Scaffold
The "drupal/core-composer-scaffold" plugin was not loaded as plugins are disabled.
  - Installing drupal/core-project-message (11.3.1): Mirroring from composer/Plugin/ProjectMessage
The "drupal/core-project-message" plugin was not loaded as plugins are disabled.
  - Installing drupal/core-recipe-unpack (11.3.1): Mirroring from composer/Plugin/RecipeUnpack
The "drupal/core-recipe-unpack" plugin was not loaded as plugins are disabled.
  - Installing drupal/core-vendor-hardening (11.3.1): Mirroring from composer/Plugin/VendorHardening
The "drupal/core-vendor-hardening" plugin was not loaded as plugins are disabled.
```

While: `composerNoPlugins = false;` is set.

I guess this need to be fixed.
