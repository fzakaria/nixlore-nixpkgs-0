From: "vladimir-benc" <vladimir-benc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_part-db_2.4.0_=E2=86=92_2.13.1?=
Date: Wed, 01 Jul 2026 09:30:08 +0000
Message-ID: <537341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537341
X-GitHub-Login: vladimir-benc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

part-db

### Upstream version

2.13.1

### Nixpkgs version

2.4.0

### Changelog

https://github.com/Part-DB/Part-DB-server/releases/tag/v2.13.1

### Additional context

Also i realize that the default storage from part-db is not easily adjustable and by default point to the part-db /nix/store/.../public/media and /nix/store/.../uploads which are not writable and therefore you cannot upload ANY attachment in Part-DB. It just render a 500 Internal server error and seems like a bug to me.

Currently i apply an overlay to get it working, but it would be nice to have these configurable via the module options at build time:

```
overlays = [
      (final: prev: {
        part-db = prev.part-db.overrideAttrs (old: {
          postPatch = (old.postPatch or "") + ''
            substituteInPlace config/parameters.yaml \
              --replace "partdb.attachments.dir.media: 'public/media/'" \
                        "partdb.attachments.dir.media: '/var/lib/part-db/public/media/'"

            substituteInPlace config/parameters.yaml \
              --replace "partdb.attachments.dir.secure: 'uploads/'" \
                        "partdb.attachments.dir.secure: '/var/lib/part-db/uploads/'"
          '';
        });
      })
    ];


  # 6. Part-DB Directories
  systemd.tmpfiles.rules = [
    "d /var/lib/part-db/uploads 0750 part-db part-db -"
    "d /var/lib/part-db/public 0755 part-db part-db -"
    "d /var/lib/part-db/public/media 0755 part-db part-db -"
  ];
```

There were also some security patches between 2.4.0 and 2.13.1 and maybe the APP_SECRET will need also some attention and module modifications.

I was able to build 2.13.0 by forking nixpkgs and make just hash and version changes, but introducing configurable storage options etc.. is out of my skills currently.


### Notify maintainers

@felbinger 
@oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537341
