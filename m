From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt-websocket: 0.16.3 -> 0.16.4
Date: Fri, 12 Jun 2026 19:00:55 +0000
Message-ID: <530846.c4694370122@nixpkgs.nixlore.dev>
In-Reply-To: <530846@nixpkgs.nixlore.dev>
References: <530846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530846#issuecomment-4694370122
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec feel free to jump in here too X)

These are a bit of a smoking gun:
```sh
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument 'doc'
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument 'doc'
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument 'doc'
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument 'doc'
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument 'doc'
```

It looks like at least one dependency is ahead of the requirements.
