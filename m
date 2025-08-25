From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: better handling of SDDM xauth files
Date: Mon, 25 Aug 2025 12:40:41 +0000
Message-ID: <436763.rc2297994892@nixpkgs.nixlore.dev>
In-Reply-To: <436763.patch.68c2b33eadd4@nixpkgs.nixlore.dev>
References: <436763@nixpkgs.nixlore.dev> <436763.patch.68c2b33eadd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436763#discussion_r2297994892
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxqt.nix b/nixos/tests/lxqt.nix
> @@ -37,7 +37,7 @@
>        with subtest("Wait for login"):
>            machine.wait_for_x()
>            machine.wait_for_file("/tmp/xauth_*")
> -          machine.sleep(1)
> +          machine.wait_until_succeeds("test -s /tmp/xauth_*")

Why not `wait_for_file` ?
https://github.com/NixOS/nixpkgs/blob/baa3367ea6e7f220e8fdda07445878d9a33525cd/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L727

`test -e` does work with globs. I suppose it doesn't check whether it is a socket, but does that matter that much if we didn't care before about whether it was sockets? THis feels a bit like reinventing the wheel...

```suggestion
          machine.wait_for_file("/tmp/xauth_*")
```
