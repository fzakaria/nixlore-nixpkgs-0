From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/github-runners: GitHub App runners re-register on every start
Date: Sun, 11 Oct 2026 14:42:04 +0000
Message-ID: <572836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572836
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A `services.github-runners.<name>` runner that authenticates with `githubApp` (#533377) registers itself again on every service start, even when it is not `ephemeral` and nothing changed. Its `unconfigure-github-app` `ExecStartPre` always does all of this:

1. mints an installation token and deletes the runner through the API (`github-runner-remove`);
2. wipes the state directory;
3. fetches a fresh registration token;
4. runs `Runner.Listener configure`.

`ExecStopPost` also de-registers the runner on every stop.

A `tokenFile` runner does not do this. Its `unconfigure` script keeps the registration when `.nixos-current-config.json` and the token are unchanged (`diff_config`).

### Impact

On every start, a GitHub App runner spends about 4 seconds on registration before it listens for jobs. On a NixOS CI host with persistent runners, every reboot and every config switch pays that cost, and the runner briefly shows up as a new registration in the GitHub UI. Measured on `github-runner` 2.337.0:

| step | time |
|---|---|
| installation token + API remove | 1.0s |
| registration token + start `config.sh` | 0.4s |
| `Runner.Listener configure` (.NET start, connect, replace) | 2.8s |
| listener start + connect | 2.0s |

The first three rows only exist because the runner registers again.

### Proposal

Add an opt-in `githubApp.reuseRegistration` option, default `false` so behaviour stays the same. With it enabled, a non-ephemeral App runner keeps its registration the way a `tokenFile` runner does:

- **On start:** if the credential files are present and the registration config (including the App `id` and `login`) is unchanged, skip the API calls and the registration and only clean the work directory. Otherwise register as today.
- **On stop:** do not de-register. After a failed run, drop the credentials, so the next start registers again instead of reusing credentials GitHub may have revoked.

To keep the registration across reboots, users persist the runner's state directory.

### Notify maintainers

@veehaitch @znaniye

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572836
