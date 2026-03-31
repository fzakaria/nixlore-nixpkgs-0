From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 8.0.3 -> 8.0.5
Date: Tue, 31 Mar 2026 22:01:23 +0000
Message-ID: <504115.c4165852333@nixpkgs.nixlore.dev>
In-Reply-To: <504115@nixpkgs.nixlore.dev>
References: <504115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504115#issuecomment-4165852333
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, runs OK on my end.

I tried building locally with `doCheck = true;` and had 3 tests fail :(
```
...
      with feed items
Missing chrome or resource URL: chrome://global/skin/browser.css
JavaScript error: resource://zotero/SingleFile/lib/single-file-hooks-frames.js, line 1: TypeError: setting getter-only property "Image"
JavaScript error: resource://zotero/SingleFile/lib/single-file-hooks-frames.js, line 1: TypeError: setting getter-only property "innerHeight"
      ❌️ [FAIL] should add a translated feed item retrieved from a URL
        expected 88 to equal 106 at
@resource://zotero-unit-tests/collectionTreeTest.js:1458:16

...
    Feeds pseudo-library
    ❌️ [FAIL] should contain feed items from all feeds
      expected 1 to equal 2 at
@resource://zotero-unit-tests/collectionTreeTest.js:1489:14

    ❌️ [FAIL] should be filterable
      expected 88 to equal 110 at
@resource://zotero-unit-tests/collectionTreeTest.js:1509:14

```

They might just be flaky?
