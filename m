From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cinny-desktop: add gst-plugins-good to buildInputs
Date: Sun, 08 Nov 2026 03:44:32 +0000
Message-ID: <584821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584821
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

On Linux, cinny-desktop hangs with a blank window unless `GST_PLUGIN_SYSTEM_PATH_1_0` is already set by whatever launches it. This happens, for example, when a launcher starts apps as systemd user services - like Noctalia does.

The package only puts `gstreamer` and `gst-plugins-base` on the GStreamer plugin path. 

WebKitGTK asks for `autoaudiosink`, which is in `gst-plugins-good`. It gets NULL back, and the web process breaks:

```
WARN GST_ELEMENT_FACTORY gstelementfactory.c:712:gst_element_factory_make_with_properties: no such element factory "autoaudiosink"!
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess): GLib-GObject-CRITICAL **: invalid (NULL) pointer instance
(WebKitWebProcess): GLib-GObject-CRITICAL **: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```

Adding `gst_all_1.gst-plugins-good` to `buildInputs` and it resolves this issue.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584821
base-commit: 7274e484f80bdbce1cc3b0e2b95a263e51073920
