From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: match server revision to the published desktop release
Date: Mon, 26 Oct 2026 06:30:19 +0000
Message-ID: <579073.r5648157811@nixpkgs.nixlore.dev>
In-Reply-To: <579073@nixpkgs.nixlore.dev>
References: <579073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579073#pullrequestreview-5648157811
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines (N/A, unchanged)
- [x] package version fits guidelines (version unchanged, only `rev` and the `vscodeServer` hash)
- [x] package builds on x86_64-linux (`vscode`, `vscode.vscodeServer`)
- [x] executables tested on x86_64-linux (launched inside the NixOS test VM)
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented (comment in `update-vscode.sh`)
- [x] all depending packages build (see nixpkgs-review result above: no rebuilds; the `vscode` drv is unchanged since `rev`/`vscodeServer` are passthru-only)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (N/A, no patches)
- [x] patches that are remotely available are fetched rather than vendored (N/A, no patches)

##### Possible improvements

None.

##### Comments

Verified the mismatch and the fix:

- Microsoft's update API reports `6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1` for 1.142.0 on all platforms (`linux-x64`, `linux-arm64`, `linux-armhf`, `darwin-arm64`, `server-linux-x64`), while the GitHub tag `1.142.0` points to `d956e8a6…`. `6d62b1d` is one commit ahead of the tag ("Dummy whitespace change to README.md (https://github.com/microsoft/vscode/pull/341669)").
- On master, `.commit` in `product.json`:
  - `vscode`: `6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1`
  - `vscode.vscodeServer`: `d956e8a6ac5d904486557eea07e1d6bd62a4d36f`
- With this PR, `vscode.vscodeServer` reports `6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1`, matching the desktop build. The new hash matches my own `nix-prefetch-url`.
- The new jq filter in `update-vscode.sh` extracts the commit correctly for 1.142.0

I also ran `nixosTests.vscode-remote-ssh` with broken allowed. The `VSCODE_COMMIT == SERVER_COMMIT` assertion now passes. The test then hangs in the first subtest: the client is blocked by the new "Welcome to VS Code / Sign in to use GitHub Copilot" onboarding dialog, and after dismissing it manually it stays at "Downloading VS Code Server..." instead of using the preloaded server. I didn't dig further. This looks like a pre-existing reason for `broken = true` and is out of scope here.

https://github.com/user-attachments/assets/2cc42e29-880c-4556-8e5e-138a0897dd9a

https://github.com/user-attachments/assets/9aa0d411-7701-4ef1-b836-c7c5df14f2c6

Reviewed-by: Misaka13514 <Misaka13514@users.noreply.github.com>
