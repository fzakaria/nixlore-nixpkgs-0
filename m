From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recordbox: fix build
Date: Wed, 25 Mar 2026 18:20:55 +0000
Message-ID: <503213.r4008853557@nixpkgs.nixlore.dev>
In-Reply-To: <503213@nixpkgs.nixlore.dev>
References: <503213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503213#pullrequestreview-4008853557
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When loading from a directory that contains a `cover.jpg` (external cover), I'm getting:

```
2026-03-25T18:01:49.086888Z  WARN recordbox::utils::image_loader: Failed to load image: No image loaders are configured. You might need to install a package like glycin-loaders.
Used config: Config {
    image_loader: {},
    image_editor: {},
}
```

I guess the patches were there for a reason, but correctly applying the cargo vendor patch (an extra directory level in `$cargoDeps` was introduced by https://github.com/NixOS/nixpkgs/pull/387337) also doesn't help. Maybe this is due to upstream still using glycin 2 (Rust)? If upstream used glycin 3, we could just use the hooks provided by libglycin.

Also, in case we're gonna remove the patching logic, we should probably also remove the now unused `fix-glycin-paths.patch`.
