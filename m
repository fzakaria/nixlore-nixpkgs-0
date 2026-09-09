From: "someonewithpc" <someonewithpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk4: 4.22.4 -> 4.22.5
Date: Wed, 09 Sep 2026 18:42:11 +0000
Message-ID: <561695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561695
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps gtk4 to 4.22.5 ([NEWS](https://gitlab.gnome.org/GNOME/gtk/-/blob/4.22.5/NEWS)), which includes the two fixes this derivation was carrying as patches, so both are dropped:

- `fix-32bit-VkImage-null.patch`, upstream [!9989](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/9989)
- the munmap() fix for the dmabuf format table, upstream [!10305](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/10305) (commit [a8a5692c](https://gitlab.gnome.org/GNOME/gtk/-/commit/a8a5692ce3c334672ac325cf8f1257a138843bf6))

The munmap() fix is why this PR exists. `linux_dmabuf_format_table()` called `munmap()` on a heap-allocated struct instead of the actual mapping while releasing the previous dmabuf feedback format table. `munmap()` normally rejects the misaligned address silently, but when `malloc()` returns a page-aligned chunk it succeeds and unmaps live heap, and the next `g_clear_pointer()` in `linux_dmabuf_done()` segfaults. Any GTK4 Wayland client is affected when its compositor re-sends `zwp_linux_dmabuf_feedback_v1.format_table` during the client's lifetime; Hyprland does this on every monitor hotplug or DisplayPort link retrain. Confirmed against a real crash via coredump and backtrace (frame #0: `linux_dmabuf_done` in `libgtk-4.so.1`).

History: this PR originally backported a8a5692c as a patch; 4.22.5 was tagged in the meantime and the reviewer asked for a bump instead.

Targeted at `staging`, since gtk4 is a mass rebuild.

Verified gtk4 itself builds on x86_64-linux with the bump. I have not re-verified the crash fix on 4.22.5 yet: getting it onto my desktop means rebuilding most of the system against staging, which takes a while. I will report back once that is done and it has been running for a bit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Disclosure per the [automation/AI policy]: I identified, applied, and tested the original backport myself (build, reverse-dependents, daily use). Claude Code (Claude Sonnet 5, then Claude Opus 5 for the bump) assisted with the derivation edit, this PR description and the commit message, which I reviewed and edited before submitting.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561695
base-commit: 9a01c06e9798788ac182bbbabb1ed548e35bec4d
