From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.beets: 2.8.0 -> 2.9.0
Date: Sun, 12 Apr 2026 07:20:52 +0000
Message-ID: <509143.c4230984282@nixpkgs.nixlore.dev>
In-Reply-To: <509143@nixpkgs.nixlore.dev>
References: <509143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509143#issuecomment-4230984282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, `python313Packages.beets-audible` built fine for me, `python3Packages.beets-alternatives` failed with a single test failure:
```

=================================== FAILURES ===================================
______________________ TestExternalCopy.test_update_older ______________________

self = <test.cli_test.TestExternalCopy object at 0x7ffff4eee570>

    def test_update_older(self):
        item = self.add_external_track("myexternal")
        sleep(0.1)
        item["composer"] = "JSB"
        item.store()
        item.write()
    
        self.runcli("alt", "update", "myexternal")
        item.load()
        mediafile = MediaFile(self.get_path(item))
>       assert mediafile.composer == "JSB"
E       AssertionError: assert None == 'JSB'
E        +  where None = <mediafile.MediaFile object at 0x7fffa9597460>.composer

test/cli_test.py:283: AssertionError
----------------------------- Captured stdout call -----------------------------
+/build/pytest-of-nixbld/pytest-0/test_update_older0/Non-Album/artist 1/track 1.mp3
*/build/pytest-of-nixbld/pytest-0/test_update_older0/Non-Album/artist 1/track 1.mp3
------------------------------ Captured log call -------------------------------
DEBUG    beets:logging.py:149 Sending event: database_change
DEBUG    beets:logging.py:149 Sending event: item_copied
DEBUG    beets:logging.py:149 Sending event: database_change
DEBUG    beets:logging.py:149 Sending event: write
DEBUG    beets:logging.py:149 Sending event: after_write
DEBUG    beets:logging.py:149 no user configuration found at /build/pytest-of-nixbld/pytest-0/test_update_older0/beets_lib/config.yaml
DEBUG    beets:logging.py:149 data directory: /build/pytest-of-nixbld/pytest-0/test_update_older0/beets_lib
DEBUG    beets:logging.py:149 Parsed query: AndQuery([SubstringQuery('myexternal', 'true', fast=False)])
DEBUG    beets:logging.py:149 Parsed sort: NullSort()
DEBUG    beets:logging.py:149 Parsed query: AndQuery([NoneQuery('album_id', True)])
DEBUG    beets:logging.py:149 Parsed sort: NullSort()
DEBUG    beets.alternatives:logging.py:149 alternatives: copying /build/pytest-of-nixbld/pytest-0/test_update_older0/Non-Album/artist 1/track 1.mp3
DEBUG    beets:logging.py:149 Sending event: database_change
DEBUG    beets:logging.py:149 Sending event: alternatives.item_updated
DEBUG    beets:logging.py:149 Sending event: cli_exit
DEBUG    beets:logging.py:149 Sending event: database_change
DEBUG    beets:logging.py:149 Sending event: write
DEBUG    beets:logging.py:149 Sending event: after_write
DEBUG    beets:logging.py:149 no user configuration found at /build/pytest-of-nixbld/pytest-0/test_update_older0/beets_lib/config.yaml
DEBUG    beets:logging.py:149 data directory: /build/pytest-of-nixbld/pytest-0/test_update_older0/beets_lib
DEBUG    beets:logging.py:149 Parsed query: AndQuery([SubstringQuery('myexternal', 'true', fast=False)])
DEBUG    beets:logging.py:149 Parsed sort: NullSort()
DEBUG    beets:logging.py:149 Parsed query: AndQuery([NoneQuery('album_id', True)])
DEBUG    beets:logging.py:149 Parsed sort: NullSort()
DEBUG    beets:logging.py:149 Parsed query: AndQuery([NoneQuery('album_id', True)])
DEBUG    beets:logging.py:149 Parsed sort: NullSort()
DEBUG    beets:logging.py:149 Sending event: write
DEBUG    beets:logging.py:149 Sending event: after_write
DEBUG    beets:logging.py:149 Sending event: alternatives.item_updated
DEBUG    beets:logging.py:149 Sending event: cli_exit
=========================== short test summary info ============================
FAILED test/cli_test.py::TestExternalCopy::test_update_older - AssertionError: assert None == 'JSB'
========================= 1 failed, 36 passed in 5.19s =========================
```
Reported upstream here:

- https://github.com/geigerzaehler/beets-alternatives/issues/212
