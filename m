From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema-rs: 0.38.1 -> 0.39.0
Date: Mon, 19 Jan 2026 08:18:31 +0000
Message-ID: <480990.r3676840623@nixpkgs.nixlore.dev>
In-Reply-To: <480990@nixpkgs.nixlore.dev>
References: <480990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480990#pullrequestreview-3676840623
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and tested on `x86_64-linux`.
```bash
╭╴nixos at nixpkgs on  pr-480990
╰─ nix-shell -I nixpkgs=. -p python3 -p python3Packages.jsonschema-rs --run '
python - <<EOF
import jsonschema_rs, os, glob

print("imported from:", jsonschema_rs.__file__)

from jsonschema_rs import validate
validate(
    {"a": 1},
    {"type": "object", "properties": {"a": {"type": "integer"}}, "required": ["a"]},
)
print("OK")
EOF
'
imported from: /nix/store/v86sy5jacpgwsl8hd86vmwa9c5r5qqnq-python3.13-jsonschema-rs-0.39.0/lib/python3.13/site-packages/jsonschema_rs/__init__.py
OK
```
Don't have access to a Darwin machine.

Reviewed-by: DutchGerman <DutchGerman@users.noreply.github.com>
