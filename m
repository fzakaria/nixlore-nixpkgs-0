From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 06:40:58 +0000
Message-ID: <428972.c3125752469@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3125752469
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason that test isn't in this PR is because `sleep 10` is not an acceptable way to wait for the DM to show up. If anyone has a better idea we can try to get that in here.

This should solve the problem; comments are welcome.

```diff
-machine.wait_for_unit("display-manager.service")
-machine.succeed("sleep 10")
+machine.wait_for_unit("multi-user.target")
```

No DM test can pass! `assert output == "/dev/null", "Getty was not disabled"
`
