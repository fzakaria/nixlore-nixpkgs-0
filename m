From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: fix build
Date: Tue, 03 Mar 2026 09:31:12 +0000
Message-ID: <496015.c3989767763@nixpkgs.nixlore.dev>
In-Reply-To: <496015@nixpkgs.nixlore.dev>
References: <496015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496015#issuecomment-3989767763
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure it's intentional that `nodejs-slim` no longer exposes the `corepack` executable? The PR you linked to (#487796) changed the documentation to this, which suggests otherwise:

```
`nodejs-slim` has a `npm` and a `corepack` outputs, and `nodejs` no longer has a `libv8` output.
```

`nodejs-slim` used to include `corepack`, but updating `nixpkgs` from 2343bbb58f99267223bc2aac4fc9ea301a155a16 to 4215e62dc2cd3bc705b0a423b9719ff6be378a43 has broken our environments due to missing `corepack`.
