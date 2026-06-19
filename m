From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] datadog-pup: init at 1.8.0
Date: Fri, 19 Jun 2026 16:05:37 +0000
Message-ID: <533338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533338
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add datadog-pup (https://github.com/DataDog/pup). The upstream package (and the binary) are just called pup, but there's already a package in nixpkgs called that.

Here's an example of it being used (filtering most of the long list):
```
❯ pup metrics query --query "avg:system.cpu.user{*}" --from 1h | jq '.series[].pointlist |= .[:2]'
{
  "from_date": 1784643679000,
  "group_by": [],
  "message": "",
  "query": "avg:system.cpu.user{*}",
  "res_type": "time_series",
  "resp_version": 1,
  "series": [
    {
      "aggr": "avg",
      "attributes": {},
      "display_name": "system.cpu.user",
      "end": 1784647279000,
      "expression": "avg:system.cpu.user{*}",
      "interval": 20,
      "length": 180,
      "metric": "system.cpu.user",
      "pointlist": [
        [
          1784643680000.0,
          8.966297855328193
        ],
        [
          1784643700000.0,
          8.65768472250115
        ]
      ],
      "query_index": 0,
      "scope": "*",
      "start": 1784643680000,
      "tag_set": [],
      "unit": [
        {
          "family": "percentage",
          "id": 17,
          "name": "percent",
          "plural": "percent",
          "scale_factor": 1.0,
          "short_name": "%"
        },
        null
      ]
    }
  ],
  "status": "ok",
  "times": [],
  "to_date": 1784647279000,
  "values": []
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533338
base-commit: bf4ac76fa1e9b359eba103f0942ba969c7e46ebe
