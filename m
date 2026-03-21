From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Sat, 21 Mar 2026 21:23:57 +0000
Message-ID: <496560.c4104448174@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#issuecomment-4104448174
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just cobbled together a script, running it now.

```py
from subprocess import run
from os.path import dirname
from typing import cast
import sys
import re
import json
import io

prefixRemover = re.compile(r"(/nix/store/.*-source/)(.*)(:\d*)")
gotHash = re.compile(r"got:\s+(\S+)")

if isinstance(sys.stdout, io.TextIOWrapper):
  sys.stdout.reconfigure(line_buffering=True)

for line in sys.stdin:
  obj = json.loads(line)
  attrPath = ".".join(cast(list[str], obj["attrPath"]))
  position = cast(str, obj["extraValue"]["position"])
  match = prefixRemover.match(position)
  if match is not None:
    position = match.group(2)
  else:
    print(f"WARNING: Expected {position} to match {prefixRemover} (attrpath: {attrPath})")
    continue
  parent = dirname(position)
  if run(["grep", "-qr", "url = \"https", parent], capture_output=True).returncode != 0:
    print(f"\nSKIPPED: 'url = \"https' not found in {parent} ({attrPath})")
    continue
  files = run(["fd", "-t", "f", "-e", "nix", ".", parent], capture_output=True, text=True)
  for f in files.stdout.splitlines():
    print(f"\nSTARTED: {position} ({attrPath})")
    match = None
    hash_after = None
    hash_before = run(["nix-instantiate", "--eval", "--raw", "-A", attrPath + ".src.outputHash"], capture_output=True, text=True).stdout
    run(["sed", "-i", 's/sha256 = ".*"/sha256 = ""/g', f])
    run(["sed", "-i", 's/hash = ".*"/hash = ""/g', f])
    git = run(["git", "diff", "--exit-code", "--stat"], capture_output=True, text=True)
    if git.returncode != 0:
      result = run(["nix-build", "-A", f"{attrPath}.src"], capture_output=True, text=True)
      if not result.stderr.find("hash mismatch in fixed-output derivation"):
        print(f"WARNING: no mismatch for {f} ({attrPath})")
      else:
        match = gotHash.search(result.stderr)

      if match is None:
        print(f"WARNING: cannot find new hash for {f} ({attrPath})")
      else:
        hash_after = match.group(1)
        if hash_before == hash_after:
          print(f"SUCCESS: hash matches for {f} ({attrPath})")
        else:
          print(f"FAILURE: hash mismatch: {hash_before} (before) does not match {hash_after} (after) for {f} ({attrPath})")
      run(["git", "restore", "."])
    else:
      print(f"WARNING: no difference made for {f} ({attrPath})")
```
