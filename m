From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: replace rev with tag
Date: Wed, 13 Aug 2025 03:44:02 +0000
Message-ID: <433268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p nix python3 python3Packages.loguru python3Packages.requests

import json
import os
import re
import subprocess
from pathlib import Path
from typing import Optional
from urllib.parse import urlparse

import requests
from loguru import logger

GITHUB_TOKEN = os.environ["GITHUB_TOKEN"]


def execute_command(
    commandline: list[str], env: Optional[dict[str, str]] = None
) -> str:
    logger.debug("Executing command: {}", commandline)
    result = subprocess.run(
        commandline,
        check=False,
        capture_output=True,
        text=True,
        env=env,
    )
    if result.returncode != 0:
        logger.error("Command failed: {}", commandline)
        logger.error("STDOUT:\n{}", result.stdout)
        logger.error("STDERR:\n{}", result.stderr)
        result.check_returncode()
    return result.stdout.strip()


def tag_exists(owner, repo, tag):
    url = f"https://api.github.com/repos/{owner}/{repo}/git/refs/tags/{tag}"
    headers = {"Accept": "application/vnd.github.v3+json"}
    headers["Authorization"] = f"token {GITHUB_TOKEN}"
    r = requests.get(url, headers=headers)
    if r.status_code == 200:
        return True
    if r.status_code == 404:
        return False
    r.raise_for_status()
    return False


if __name__ == "__main__":
    with Path("metas.json").open(encoding="utf-8") as f:
        metas = json.load(f)
    src_target = "src = fetchFromGitHub {"
    src_pattern = r"src\s*=\s*fetchFromGitHub\s*\{(.*?)\};"
    for key, value in metas.items():
        position = value.get("meta", {}).get("position")
        description = value.get("meta", {}).get("description")
        if position and description:
            path = position.split(":", 1)[0]
            with Path(path).open(encoding="utf-8") as f:
                content = f.read()
                count = content.count(src_target)
                if count != 1:
                    continue
                count = content.count("pname = ")
                if count != 1:
                    continue
                count = content.count("rev = ")
                if count != 1:
                    continue
                count = content.count("src.rev")
                if count != 0:
                    continue
                count = content.count(description)
                if count != 1:
                    continue
                match = re.search(src_pattern, content, re.DOTALL)
                if not match:
                    continue
                block = match.group(1)
                rev_match = re.search(r'rev\s*=\s*"([0-9a-fA-F]{40})"', block)
                if rev_match:
                    continue
                rev_any = re.search(r'rev\s*=\s*"([^"]+)"', block)
                if not rev_any:
                    continue
                try:
                    url = execute_command([
                        "nix",
                        "eval",
                        "--raw",
                        "-f",
                        ".",
                        f"{key}.src.url",
                    ])
                except Exception:
                    continue
                rev = execute_command([
                    "nix",
                    "eval",
                    "--raw",
                    "-f",
                    ".",
                    f"{key}.src.rev",
                ])
                url_path = urlparse(url).path
                parts = url_path.lstrip("/").split("/")
                owner = parts[0]
                repo = parts[1].removesuffix(".git")
                if tag_exists(owner, repo, rev):
                    new_content = content.replace(
                        block, re.sub(r"\brev\s*=", "tag =", block, count=1)
                    )
                    with Path(path).open("w", encoding="utf-8") as fw:
                        fw.write(new_content)
                    try:
                        execute_command([
                            "nix",
                            "build",
                            "--impure",
                            "--rebuild",
                            f".#{key}.src",
                        ])
                    except Exception as e:
                        logger.exception(e)
                        execute_command(["git", "restore", str(path)])
        else:
            continue
```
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/433268
base-commit: 89723d1c9c8e4230dd067813d3cd56b70cb8e719
