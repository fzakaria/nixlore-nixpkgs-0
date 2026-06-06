From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.before-after: migrate to pyproject
Date: Sat, 06 Jun 2026 15:03:02 +0000
Message-ID: <528721.c4639338627@nixpkgs.nixlore.dev>
In-Reply-To: <528721@nixpkgs.nixlore.dev>
References: <528721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528721#issuecomment-4639338627
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528721`
Commit: `37bcd412acf90ec84b28c5dc3623f3181015888d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.django-cacheops

  :white_check_mark: 3 packages built:

- python313Packages.before-after
- python313Packages.django-cacheops
- python314Packages.before-after

---

python314Packages.django-cacheops
<pre>                precall_key = prefix
            load_script(&#x27;cache_thing&#x27;)(
                keys=[prefix, cache_key, precall_key],
                args=[
&gt;                   settings.CACHEOPS_SERIALIZER.dumps(data),
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                    json.dumps(cond_dnfs, default=str),
                    timeout
                ]
            )
E           _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Client.__init__.&lt;locals&gt;.curry.&lt;locals&gt;._curried at 0x7ffff31e7b60&gt;
E           when serializing dict item &#x27;_get_private_data&#x27;
E           when serializing tests.models.Client state
E           when serializing tests.models.Client object
E           when serializing list item 0

cacheops/getset.py:50: PicklingError
=========================== short test summary info ============================
FAILED tests/tests.py::IssueTests::test_385 - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Client.__init__....
============= 1 failed, 151 passed, 5 skipped, 4 xfailed in 2.27s ==============</pre>
