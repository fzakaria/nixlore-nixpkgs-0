From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-public-proxy: doesn't seem to respect `.settings`
Date: Thu, 31 Jul 2025 05:13:52 +0000
Message-ID: <429654.c3138585031@nixpkgs.nixlore.dev>
In-Reply-To: <429654@nixpkgs.nixlore.dev>
References: <429654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429654#issuecomment-3138585031
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.settings` isn't flat. When the documentation says

```
{
  "ipp": {
    "showHomePage": false,
    ...
  }
}
```

that's the structure you need to follow. Try this instead:

```
services.immich-public-proxy.settings = {
  ipp.allowDownloadAll = 1;
  ipp.showGalleryTitle = true;
};
```

I see the `settings` option doesn't have an example value, maybe I should add one with a nested value so people are less likely to be caught by this.

(Our tests cover the use of `settings`, btw, see [the usage](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/web-apps/immich-public-proxy.nix#L31) and the assertion a bit below that).

> I see a bunch of "Invalid route" logs that don't seem super relevant per se, but potentially related.

Almost certainly automated scanners, mine has them too.

```
Jul 22 16:16:34 empyrean ipp[8055]: 2025-07-22T16:16:34+00:00 Invalid route /wordpress
Jul 22 16:16:34 empyrean ipp[8055]: 2025-07-22T16:16:34+00:00 Invalid route /wp-admin/setup-config.php
Jul 22 16:16:35 empyrean ipp[8055]: 2025-07-22T16:16:35+00:00 Invalid route /wp-admin/install.php
```
