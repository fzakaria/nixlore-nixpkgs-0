From: "mihem" <mihem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.116 -> 1.118.1
Date: Tue, 05 May 2026 19:26:20 +0000
Message-ID: <516615.c4382328928@nixpkgs.nixlore.dev>
In-Reply-To: <516615@nixpkgs.nixlore.dev>
References: <516615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516615#issuecomment-4382328928
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah i think I have the full picture now

v0.45.1 refers to copilot

```
    "tag_name": "v0.45.1",
    "target_commitish": "356d9f0a1f27b7ee5c2e9e47b23d1f92b6cbeb49",
    "name": "copilot/0.45.1",
```

we get a mixture of those two tag forms and sort -V and tail -n1 pick v0.45.1
```
 curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | head -20
1.118.1
1.118.0
v0.45.1
1.117.0
v0.44.2
v0.44.1
1.116.0
1.115.0
1.114.0
1.113.0
1.112.0
1.111.0
1.110.1
1.110
1.109.5
1.109.2
1.109.1
1.109.0
1.108.2
1.108.1
```

Your regex works fine, thanks.

Ran the fixed updated script and tested it on my x86_64 platform and it worked fine.
