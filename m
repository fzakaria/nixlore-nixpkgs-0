From: "dvershinin" <dvershinin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gixy: 0.1.21 -> 0.2.55, switch upstream to maintained gixy-ng fork (take 2)
Date: Tue, 29 Sep 2026 05:57:12 +0000
Message-ID: <568119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568119
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-submission of #527083, which was reverted in #568041 for breaking `nixosTests.nginx`. Root cause and what changed:

`nixosTests.nginx` intentionally generates a broken vhost (`proxyPass = ";;;"`) to assert that `switch-to-configuration` fails at runtime. After `writeNginxConfig`'s `sed 's/ ;/;/g'` this becomes a zero-argument `proxy_pass;`, which crashed gixy 0.2.54 with `IndexError` at build time. Fixed upstream in gixy 0.2.55 ([changelog](https://github.com/dvershinin/gixy/blob/v0.2.55/CHANGELOG.md)): the parser now validates argument counts against nginx's own arity rules and skips, with a warning, directives nginx itself would refuse to load — so the build passes and `nginx -t` reports the breakage at runtime, exactly as the test expects.

Separately, `writeNginxConfig` now invokes `gixy -lll` (fail on HIGH-severity findings only): gixy 0.2.x ships advisory LOW/MEDIUM checks (e.g. `default_server_flag`) that flag typical module-generated configs and would otherwise fail nearly every multi-vhost config build.

Tested this time: built `nixosTests.nginx.nodes.webserver.system.build.toplevel` (all specialisations, including the intentionally-broken one) with these changes — the build log shows gixy 0.2.55 skipping the invalid directive instead of crashing: https://github.com/dvershinin/nixpkgs/actions/runs/36527770283

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable: built `nixosTests.nginx` node closure (see CI link above)
- [x] Tested basic functionality of all binary files (`gixy --version`, package test suite: 825 passed)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568119
base-commit: a85faf45dfe5a8ea34b6979d8348743d52a96fa8
