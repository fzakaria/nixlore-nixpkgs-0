From: "wiwiwa" <wiwiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_kubelet:_data-dir_should_set_to_/var/lib/kubele?= =?utf-8?q?t,_so_that_plugins_can=E2=80=A6?=
Date: Sun, 17 Aug 2025 17:02:58 +0000
Message-ID: <434509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434509
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`data-dir` in systemd unit file of `kubelet` is set to `services.kubernetes.dataDir`, which defaults to /var/lib/kubernetes. CNI plugins, such as Cilium, will register itself to /var/lib/kubelet/plugins_registry, which `kubelet` scan plugins from /var/lib/kubernetes/plugins_registry by current configuration. Kubelet can not find the plugins.

This pull request set `data-dir` to /var/lib/kubelet.

## Things done

- Built on platform:
  - [x] x86_64-linux

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/434509
base-commit: 627fcea102810633972cf2c06949901c748e4b35
