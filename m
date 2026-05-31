From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: serve config from the Nix store
Date: Sun, 31 May 2026 20:15:23 +0000
Message-ID: <525437.c4587956619@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437#issuecomment-4587956619
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at their source, specifically [here](https://github.com/autobrr/qui/blob/b10ef989b730090e89e3550d1bb42d0ce22bb18f/internal/config/config.go#L760-L770) and [here](https://github.com/autobrr/qui/blob/b10ef989b730090e89e3550d1bb42d0ce22bb18f/cmd/qui/main.go#L436-L439), the resolution priority for `dataDir` seems to be

1. the cli flag `--data-dir`
2. the env var `QUI__DATA_DIR`
3. the value set in the config file at `dataDir`
4. the parent directory of `config.toml`
5. `cwd`, which for us is `/`

Adding the default `dataDir` to `/var/lib/qui` in the config means that every file qui writes to lives in `/var/lib/qui`, same as before, with 3 exceptions that I can see:

- the `config.toml` itself (see below)
- the premium license (not supported by the nixpkgs build)
- the log files (by default, these `logPath` is set to `stdout`, and there's no issue if it's set to an absolute path. But relative paths look to be relative to the config dir. This could be fixed in this PR if it's a worry)

The only difference is that specifically the `config.toml` gets pulled out and lives just in the nix store. So, no need to pass the `--data-dir` cli flag at all when `dataDir` is declared in the `config.toml`, as it would be in this PR. And the tests I wrote show that the data is indeed getting created where we want it.

For the `tmpfiles` question, I was presupposing that we do not want the module to support imperative settings via the UI, since the current module doesn't really; it silently wipes any such changes on service restart. It's also worth noting, only 4 settings (the log settings) even support configuration from the UI right now. In that context, the `tmpfiles` route feels like a bit of a half-measure to me.

An `L+` `tmpfile` to the store would have almost the same semantics as the current `install`-based method, except the silent wipe would be on system activation instead of service restart. I think it's cleaner than a custom `ExecStartPre`, but, personally, I'm not a fan of silent changes like that from any angle. An `L` `tmpfile` would be even worse, since then no changes from the nix module would propagate after first activation.

The PR turns the silent changes into a loud error, where the user sees a 400 error if they try to imperatively change any settings. A tradeoff is that there is no window where the imperative changes work before being overwritten.

I was trying to keep this PR minimal, but completely separate direction that might be a lot better in almost every way is passing the settings via `QUI__*` environment variables and letting qui populate a real, mutable `config.toml` on-disk itself (self-seeded with default values). qui already handles merging these in-memory (environment variables are not written to disk), where the strategy is that environment variables win.

Reading [here](https://github.com/autobrr/qui/blob/77c6ea8331c4e6f4169a7453cc62ead96f41b184/internal/config/persist.go), it looks like when any of the 4 UI modifiable config options are set by an environment variable, they are considered "locked", and qui refuses a UI mutation with a message like `cannot modify <field>: locked by environment`. For any unlocked setting, qui mutates the `config.toml` and the change persists. The single downside I see to this direction would be that there is one option (`externalProgramAllowList`) that is not accessible via environment variables.

Funny enough, implementing a nearly identical strategy for `bazarr` is the PR I accidentally got tangled with this one above. Happy to close this and take a stab at it if you think it's the way to go.
