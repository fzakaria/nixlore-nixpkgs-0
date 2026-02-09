From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-openstackclient: fix subpackages builds
Date: Mon, 09 Feb 2026 19:51:31 +0000
Message-ID: <488828.c3873515081@nixpkgs.nixlore.dev>
In-Reply-To: <488828@nixpkgs.nixlore.dev>
References: <488828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488828#issuecomment-3873515081
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488828`
Commit: `9206b81b863eb257f0823791c1b07d89863f61c8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist

  :white_check_mark: 25 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nixpkgs-manual
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

---

Error logs: `x86_64-linux`

python314Packages.python-heatclient
<pre> - Worker 4 (38 tests) =&gt; 0:00:00.874727
 - Worker 5 (38 tests) =&gt; 0:00:01.071575
 - Worker 6 (38 tests) =&gt; 0:00:00.952056
 - Worker 7 (38 tests) =&gt; 0:00:00.945220
 - Worker 8 (38 tests) =&gt; 0:00:01.037203
 - Worker 9 (38 tests) =&gt; 0:00:00.834805
 - Worker 10 (38 tests) =&gt; 0:00:00.987250
 - Worker 11 (38 tests) =&gt; 0:00:01.040652
 - Worker 12 (38 tests) =&gt; 0:00:00.934268
 - Worker 13 (38 tests) =&gt; 0:00:03.081492
 - Worker 14 (38 tests) =&gt; 0:00:01.280669
 - Worker 15 (38 tests) =&gt; 0:00:01.149382
 - Worker 16 (38 tests) =&gt; 0:00:00.730424
 - Worker 17 (38 tests) =&gt; 0:00:00.929668
 - Worker 18 (38 tests) =&gt; 0:00:00.874542
 - Worker 19 (38 tests) =&gt; 0:00:00.950182
 - Worker 20 (38 tests) =&gt; 0:00:00.835197
 - Worker 21 (38 tests) =&gt; 0:00:00.708231
 - Worker 22 (38 tests) =&gt; 0:00:00.958643
 - Worker 23 (37 tests) =&gt; 0:00:00.893891</pre>

---

heatclient is failing because of tests using `request.pathname2url` that fails to add `//` after the protocol's name .

This is the underlying issue is Python Core :
- https://discuss.python.org/t/pathname2url-changes-in-python-3-14-breaking-pip-tests/97091
- https://github.com/pypa/pip/pull/13501
