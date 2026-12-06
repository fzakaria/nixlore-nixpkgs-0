From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 06 Dec 2026 22:31:52 +0000
Message-ID: <552103.c7466212510@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7466212510
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to my comment about the missing logging: while reading through `provision.nix`, I noticed two more points. I reproduced both on my mail server with the PR state `08a36c1`.

### 1. A trailing slash in `provision.urls` makes the unit hang indefinitely

In `provision.nix` (L204–207), the script waits for the server with `curl --fail $url/healthz/live`. If the URL ends in `/` (e.g. `http://host:8080/`), this becomes `//healthz/live`.

On my server:
- `/healthz/live` returns 200
- `//healthz/live` returns 404
- `stalwart-cli` itself handles the trailing slash without any problem

Consequences:
- The health check always fails, and the loop runs forever.
- Because of `&>/dev/null`, there is no output at all.
- `timeout` defaults to `null`, so the unit hangs indefinitely.
- Provisioning never happens, and there is no hint of it in the journal.

My own configuration uses the URL without a slash, so it did not affect me. But the trap is easy to miss, because the CLI works with the same URL.

Suggestions:
- **1a:** strip the trailing slash, e.g. with `map (lib.removeSuffix "/") cfg.provision.urls` or `lib.removeSuffix "/"` at the place where the URL is put together
- **1b:** alternatively or additionally, mention in the option description that the URL must be given without a trailing `/`
- optional: print a log line when the health check fails (e.g. `Waiting for $url/healthz/live …`). This would also fit my logging comment and make such cases visible right away.

### 2. `environment.systemPackages` contains a CLI that does not match the server

In `default.nix` (L409):

```nix
environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
```

This puts `pkgs.stalwart-cli` on the system path, not `cfg.provision.package`. On 26.05, `pkgs.stalwart-cli` is still version 0.15, but provision uses 2.x. So the shell has a CLI that does not match the running server. Especially when debugging provisioning by hand, this is quickly misleading.

I solved this on my side with an overlay that takes `stalwart-cli` from the same pin as the server. But it would be cleaner to solve this in the module itself.

Suggestions:
- **2a:** put the provision package on the system path:
  ```nix
  environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 cfg.provision.package);
  ```
- **2b:** alternatively, a separate option (e.g. `services.stalwart.cliPackage`) that defaults to `cfg.provision.package`, so it can be overridden separately if needed.

If it helps, I am happy to test an adjusted version on my server.

I used Claude Code to investigate this and to translate my German text.
