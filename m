From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exult: modernize
Date: Thu, 12 Nov 2026 16:52:20 +0000
Message-ID: <586923.r5878504601@nixpkgs.nixlore.dev>
In-Reply-To: <586923@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923#pullrequestreview-5878504601
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure is a bug that was fixed but the patch is not present in the latest release yet, so we can patch it instead of disabling tests:
```
    # https://github.com/exult/exult/commit/f3fcdb521bcf5531256abf07538b50fc2d33a425
    (fetchpatch2 {
      name = "mockup-palette-size.patch";
      url = "https://github.com/exult/exult/commit/f3fcdb521bcf5531256abf07538b50fc2d33a425.patch?full_index=1";
      hash = "sha256-6UBIXif8T+8bHy1PLz7rMQBI56BrT8g7rHUqPHaa3UU=";
    })
```

and

```
  doCheck = enableTools;
```

It doesn't fail on linux, but it should be present there as well. I only tested it on darwin, with the patch applied.
