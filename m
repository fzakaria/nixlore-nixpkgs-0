From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exclude `networking.stevenblack` hosts from auto-complete
Date: Sun, 01 Nov 2026 13:31:41 +0000
Message-ID: <581759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581759
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To illustrate the issue:

1. Set `networking.stevenblack.enable = true`
2. Switch to the new configuration
3. Open Bash or Zsh
4. Type `ssh` followed by a space
5. Press `Tab`

At this point, all 73000+ hosts in the stevenblack blocklist are included in the list of completions, completely swamping any legitimate host names. It's extremely unlikely that anyone would want to SSH to any of the hosts which _[cannot be SSHed to](https://en.wikipedia.org/wiki/0.0.0.0),_ since they are assigned the IPv4 address 0.0.0.0. So these hosts should be excluded from all auto-complete lists.

This seems low-risk enough that we probably don't need another flag to control this behaviour. But if it's deemed to be needed, it should probably default to the value of `networking.stevenblack.enable`, so that users get the most user friendly behaviour out of the box.

## Additional info

[Relevant line in the Zsh codebase](https://github.com/zsh-users/zsh/blob/3d7215cc8277b39cd1e24ce5a04376d45bfbabf0/Completion/Unix/Type/_hosts#L22), where it calls `getent hosts`. An implementation of this feature should retain the existing features in that script, including:

- Read SSH `known_hosts` files
- Remove comments from `/etc/hosts` lines
- Filter in/out IPs based on the `use-ip` setting
- Speed (a simple solution like passing the result through `grep` could possibly be much slower)

Because of the complex script and >34k word `man zshcompsys`, I'm not sure what the best solution would be. Some possibilities:

- Patch the `_hosts` script ([POC](https://gitlab.com/engmark/root/-/merge_requests/1412/diffs?commit_id=083090e4e5162d8fcb567cb6a0d2514cff2285b1)). It hasn't changed in nine years, so this might be stable enough.
- Replace the `_hosts` script with a modified version. Less likely to break because of a Zsh upgrade, but we might miss any big improvements/bug fixes to the upstream script.
- Patch `getent hosts` to exclude 0.0.0.0 IPs. This would probably have unintended consequences, so it's probably too risky.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581759
