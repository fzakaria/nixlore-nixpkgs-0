From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tattoy: init at 0.1.8
Date: Sun, 27 Jul 2025 14:06:45 +0000
Message-ID: <428828.rc2234001032@nixpkgs.nixlore.dev>
In-Reply-To: <428828.rc2233973133@nixpkgs.nixlore.dev>
References: <428828@nixpkgs.nixlore.dev> <428828.rc2233973133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428828#discussion_r2234001032
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tattoy/package.nix b/pkgs/by-name/ta/tattoy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +    libxcb
> +  ];
> +
> +  # tests do not pass

The tests seem to need to run on a debug build (e.g. we'd have to build twice). Some of the shebangs would need to be patched. And, [some of the tests are documented as flaky, though I haven't observed nondeterministic behavior](https://github.com/tattoy-org/tattoy?tab=readme-ov-file#testing).

There's some really insightful discussion [here](https://github.com/tattoy-org/tattoy/pull/104) that I was not aware of when I was packaging this. After applying the notes given, three of the tests still fail for me (even when I build imperatively outside the sandbox), and I'm not sure why yet.

I can either:

- Add the shebang patches and set the tests to run a debug build. I'm concerned that the tests would still be flaky.
- Skip the 12 e2e tests (document the reasons) and run the rest of the tests. It doesn't look like this would require a debug build. The rest of the tests pass for me consistently.

Would the second bullet point would suffice? No worries if not. I can dig more into it.
