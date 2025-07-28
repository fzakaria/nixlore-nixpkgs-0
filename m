From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty with lib.maintainers and lib.maintainers
Date: Mon, 28 Jul 2025 11:11:02 +0000
Message-ID: <428974.c3126729737@nixpkgs.nixlore.dev>
In-Reply-To: <428974@nixpkgs.nixlore.dev>
References: <428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428974#issuecomment-3126729737
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, yes it was scripted. This pr is just reapplication of #330664, script is also from there

```bash
find -type f -name '*.nix' -print0 | xargs -P "$(nproc)" -0 sed -i \
  -e 's!with lib.maintainers; \[ *\];![ ];!' \
  -e 's!with maintainers; \[ *\];![ ];!'
```
