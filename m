From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: clarify that root commands need a login shell
Date: Tue, 23 Jun 2026 18:20:19 +0000
Message-ID: <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
In-Reply-To: <534690@nixpkgs.nixlore.dev>
References: <534690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534690/commits/e209c156788ee169508a55aa8a6fb6e4bb4280df
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-channel` reads its channel list from $HOME/.nix-channels, so running
it through a non-login `sudo`/`su` keeps the caller's $HOME and operates
on the wrong user's channels (e.g. `nix-channel --list` prints nothing).

Add a login-shell prerequisite before the first root command in the
upgrading chapter, so the commands that follow work as written, and
rewrite the per-user channel note to lead with what a login shell does
before describing the mistake.

Trim the `#`-prompt note in the preface to a single sentence; the
login-shell details belong next to the commands that need them.

Closes #27172

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 .../manual/installation/upgrading.chapter.md  | 30 +++++++++++++++----
 nixos/doc/manual/preface.md                   |  2 +-
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index fbe2eff75958..c96861002237 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -41,8 +41,22 @@ supported stable release.
 When you first install NixOS, you're automatically subscribed to the
 NixOS channel that corresponds to your installation source. For
 instance, if you installed from a 26.05 ISO, you will be subscribed to
-the `nixos-26.05` channel. To see which NixOS channel you're subscribed
-to, run the following as root:
+the `nixos-26.05` channel.
+
+Commands below are prefixed with `#` and have to be run as root in a
+login shell:
+
+```ShellSession
+$ sudo -i
+```
+
+Without `sudo`:
+
+```ShellSession
+$ su -
+```
+
+To see which NixOS channel you're subscribed to, run:
 
 ```ShellSession
 # nix-channel --list | grep nixos
@@ -84,9 +98,15 @@ by running
 which is equivalent to the more verbose `nix-channel --update nixos; nixos-rebuild switch`.
 
 ::: {.note}
-Channels are set per user. This means that running `nix-channel --add`
-as a non root user (or without sudo) will not affect
-configuration in `/etc/nixos/configuration.nix`
+Channels are set per user. `nix-channel` reads and writes
+`$HOME/.nix-channels`, so it acts on the channels of whoever owns the
+current `$HOME`. A login shell sets `$HOME` to `/root`, which is why the
+commands above act on root's channels — the ones
+`/etc/nixos/configuration.nix` uses.
+
+Plain `sudo` and `su` keep your own `$HOME`. `nix-channel --list` then
+lists your own channels, and prints nothing when you have none.
+`nix-channel --add` adds the channel for your user alone.
 :::
 
 ::: {.warning}
diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
index b33af979c5a9..80906b663e6e 100644
--- a/nixos/doc/manual/preface.md
+++ b/nixos/doc/manual/preface.md
@@ -7,5 +7,5 @@ Additional information regarding the Nix package manager and the Nixpkgs project
 If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
 
 ::: {.note}
-Commands prefixed with `#` have to be run as root, either requiring to login as root user or temporarily switching to it using `sudo` for example.
+Commands prefixed with `#` have to be run as root.
 :::
