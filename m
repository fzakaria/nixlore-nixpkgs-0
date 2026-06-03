From: "philboe" <266730+philboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: update release notes about grafana-loki output split
Date: Wed, 03 Jun 2026 19:20:42 +0000
Message-ID: <527700.patch.5526c79d8ee9@nixpkgs.nixlore.dev>
In-Reply-To: <527700@nixpkgs.nixlore.dev>
References: <527700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527700/commits/5526c79d8ee952a80cb1ed3de7bea75b6cbbd8b3
X-GitHub-Login: philboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b286c10f7cb9..2238fed90584 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 - Python 2 has been removed from the top-level package set, as it is long past end-of-life. The `python2`, `python27`, `python2Full`, `python27Full`, `python2Packages`, and `python27Packages` attributes, along with the legacy `python`, `pythonFull`, and `pythonPackages` aliases, now throw an error directing you to `python3`. The `isPy2` and `isPy27` package flags have been removed accordingly. The only remaining Python 2 interpreter is vendored inside the `resholve` package for its `oil` dependency and is not exposed for general use.
 
+- `grafana-loki` now splits its executables into separate outputs. The `loki`server remains in the default output. `logcli`, `lokitool` and `loki-canary` moved into the `logcli`, `lokitool` and `canary` outputs respectively. Configurations that relied on these binaries being in the default output must reference the corresponding output, such as `pkgs.grafana-loki.logcli`.
+
 - `services.timesyncd.extraConfig` has been removed in favor of the structured [](#opt-services.timesyncd.settings.Time) option. Use `services.timesyncd.settings.Time` to set any `timesyncd.conf(5)` option directly. For example, replace `services.timesyncd.extraConfig = "PollIntervalMaxSec=180";` with `services.timesyncd.settings.Time.PollIntervalMaxSec = 180;`.
 
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
