From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: 11.1.0 -> 11.5.2
Date: Sun, 13 Sep 2026 17:25:57 +0000
Message-ID: <562700.r5191518976@nixpkgs.nixlore.dev>
In-Reply-To: <562700@nixpkgs.nixlore.dev>
References: <562700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562700#pullrequestreview-5191518976
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update! I reviewed this and reproduced the aarch64-darwin failure locally.

I think there's a better fix here than skipping the test.

The diagnosis above is right - `TestWaitingSendExitsPromptlyOnInterrupt` fails because its local relay can't bind inside the sandbox. Two small corrections though:

- The port isn't fixed at 47283. The test uses `basePort := 40000 + os.Getpid()%10000`.
- The error is `bind: operation not permitted`, not `address already in use`. That's the macOS sandbox refusing the bind, not a port clash.
- `LC_UUID` is causing non-deterministic build warning, but imho this is not an issue in the current scenario. 

What actually happens: `setupLocalRelay` looks for a free port with `utils.FindOpenPorts("127.0.0.1", ...)`, which counts a port as free if it *can't* dial it. In the darwin sandbox nothing can be dialled, so the first port always looks free. cro then binds it on all interfaces (empty host, so `:PORT`) and the sandbox says no.
Linux is fine because each build gets its own network namespace.

So instead of skipping, we can just give the build the permission it needs:

```nix
  __darwinAllowLocalNetworking = true;

  passthru = {
    tests = {
```

I tested this on aarch64-darwin: green with the sandbox on, three reruns in a row, and the x86_64-linux `.drv` hash is unchanged so it costs nothing on Linux. It also keeps the test running, which matters here - `subPackages = [ "." ]` means that file is the only thing `checkPhase` executes, so skipping it would leave darwin with no test coverage at all.

@ryan4yin @equirosa would appreciate your take on the local networking bit. It's already used in ~900 packages,
but I'm not sure how the community feels about it as the go-to answer for this kind of thing.
