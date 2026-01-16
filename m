From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Fri, 16 Jan 2026 21:43:05 +0000
Message-ID: <451424.c3761921015@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3761921015
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice thanks; is that something I can produce locally as well?

Yes, but you need to revert e19bb692c26cfe31bc38e24ea9787d300002f3c1, so that my script works.

Then you just need to run `nix-instantiate --eval --raw --expr "import ./pkgs/top-level/packages-info.nix {}" > packages.json` to generate the metadata file, and then you can run a simple Python script like this to generate the list:

```python
import json

with open('packages.json', 'r') as file:
    data = json.load(file)

packages = data['packages']

for name ,package in packages.items():
    if "pname" not in package.keys():
        print(name)
```
