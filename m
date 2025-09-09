From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frigate: add converted OpenVINO SSDLite MobileNetV2 model
Date: Tue, 09 Sep 2025 05:05:14 +0000
Message-ID: <441384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441384
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Frigate package now also includes the converted OpenVINO SSDLite MobileNetV2 detection model, same as the official Frigate Docker image does. During build, it downloads the SSDLite MobileNetV2 TensorFlow model and converts it to OpenVINO format using the modern (non- deprecated) openvino.convert_model() API.

This implementation does not use the suggestion from the previous TODO comment and does not reuse the script that Frigate uses to convert the model for the official Docker image. This way it avoids using the deprecated openvino-dev Python package, which is also not available in nixpkgs.

The model can now be referenced in the Frigate settings like this:
```
detectors = {
  ov_0 = {
    type = "openvino";
    device = "GPU";
  };
  # ...
};

model = {
  width = 300;
  height = 300;
  input_tensor = "nhwc";
  input_pixel_format = "bgr";
  path = "${pkgs.frigate}/share/frigate/ssdlite_mobilenet_v2_fp16.xml";
  labelmap_path = "${pkgs.frigate}/share/frigate/coco_91cl_bkgr.txt";
};
```
Closes #401399

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441384
base-commit: 1c8d52a3a2f4812bf15898e00ae9a15509faa0a3
