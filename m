From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockoutcitylauncher: init at 2.4.6
Date: Sun, 09 Aug 2026 19:04:01 +0000
Message-ID: <550811.r4892284991@nixpkgs.nixlore.dev>
In-Reply-To: <550811@nixpkgs.nixlore.dev>
References: <550811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550811#pullrequestreview-4892284991
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! Looks good. Some notes:

- On launch, a developer console comes up every time:

https://github.com/user-attachments/assets/4bd0d0e8-52f2-459d-83ab-4fe8c85990a0

- Discord RPC error in the logs:
```
Error: Could not connect
    at Socket.onerror (/nix/store/7p1gv834hi01shigc1hz02gbgg25gslh-knockoutcitylauncher-2.4.6/share/knockoutcitylauncher/resources/app.asar/node_modules/discord-rpc/src/transports/ipc.js:32:16)
```
You should probably add `discord-rpc` to the package to make it available to the launcher. There are some examples in nixpkgs.

- Also getting an update check notif:
```
[8/9/2026, 1:59:33 PM] Checking for update
[8/9/2026, 1:59:33 PM] 2.4.6 => 2.4.6
```
If there's a flag or way to disable this, should probably add that in.

## :x: `nixpkgs-review` result for [#550811](https://github.com/NixOS/nixpkgs/pull/550811)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550811`
Commit: [`c64a3edf6f76fdf7ac8dc50218fc5299b3ef79bb`](https://github.com/NixOS/nixpkgs/commit/c64a3edf6f76fdf7ac8dc50218fc5299b3ef79bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c64a3edf6f76fdf7ac8dc50218fc5299b3ef79bb..pull/550811/head))
Merge: [`e77c1b07c749ece5c1e6f3ac5b005a542ca8a60f`](https://github.com/NixOS/nixpkgs/commit/e77c1b07c749ece5c1e6f3ac5b005a542ca8a60f)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/31330252543/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- knockoutcitylauncher
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- knockoutcitylauncher
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tests.config-nix-unit
