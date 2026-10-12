From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/61] nixos: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:06 +0000
Message-ID: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripted stage 1 was deprecated in 26.05 and scheduled for removal in 26.11. This is the removal.

I used `nix-eval-jobs --expr '(import ./nixos/release.nix {})' --force-recurse` to evaluate the NixOS tests, and there are no jobs failing to eval that were not already failing before this change.

I found which `.nix` files needed changing using this ast-grep rule (forgive my use of JSON rather than more concise YAML; force of habit because it's easier to copy from the playground to Python that way):

ast-grep rule JSON
```json
{
    "id": "foo",
    "language": "nix",
    "rule": {
        "any": [
            {
                "kind": "binding",
                "any": [
                    {
                        "has": {
                            "field": "attrpath",
                            "regex": "(^|\\.)systemd\\.enable$"
                        }
                    },
                    {
                        "has": {
                            "field": "attrpath",
                            "regex": "^enable$"
                        },
                        "inside": {
                            "stopBy": { "kind": "binding" },
                            "kind": "binding",
                            "field": "expression",
                            "has": { 
                                "field": "attrpath",
                                "regex": "(^|\\.)systemd$"
                            }
                        }
                    }
                ],
            },
            {
                "kind": "select_expression",
                "has": {
                    "field": "attrpath",
                    "regex": "(^|\\.)systemd\\.enable$"
                }
            },
            {
                "kind": "select_expression",
                "all": [
                    { "has": { "field": "attrpath", "regex": "^enable$" } },
                    {
                        "has": {
                            "field": "expression",
                            "has": { "kind": "identifier", "pattern": "$X" }
                        }
                    },
                    {
                        "inside": {
                            "stopBy": "end",
                            "kind": "let_expression",
                            "field": "body",
                            "has": {
                                "kind": "binding_set",
                                "has": {
                                    "kind": "binding",
                                    "all": [
                                        {
                                            "has": {
                                                "field": "attrpath",
                                                "has": {
                                                    "kind": "identifier",
                                                    "pattern": "$X"
                                                }
                                            }
                                        },
                                        {
                                            "has": {
                                                "field": "expression",
                                                "kind": "select_expression",
                                                "has": {
                                                    "field": "attrpath", 
                                                    "regex": "(^|\\.)systemd$"
                                                }
                                            }
                                        }
                                    ]
                                }
                            }
                        }
                    }
                ]
            }
        ]
    }
}

```
And I found which non-`.nix` files needed changing with:
```
rg --files-with-matches systemd\.enable --glob '!**/*.nix' --glob '!**/release-notes/**'
```
I have only built the tests that were meaningfully changed and some rudimentary tests, like `installer.simple`. i.e. I assume that an unchanged test that continues to successfully evaluate does not need to be checked for successful building.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573038
base-commit: 699d570bcdb11410e4379c0bb8cbdb88269eec08
