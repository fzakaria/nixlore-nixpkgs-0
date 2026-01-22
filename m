From: "ryanc-me" <ryanc-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs/odoo: Spawning multiple workers does not work
Date: Thu, 22 Jan 2026 08:35:31 +0000
Message-ID: <437260.c3783183810@nixpkgs.nixlore.dev>
In-Reply-To: <437260@nixpkgs.nixlore.dev>
References: <437260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437260#issuecomment-3783183810
X-GitHub-Login: ryanc-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Odoo is run in multi-process mode (`workers` > 0), it will "fork" by re-execing itself, and will assume that `argv[0]` is the path to `odoo-bin` (i.e., a Python script). See here for more info: [link](https://github.com/odoo/odoo/blob/18.0/odoo/service/server.py#L1325-L1326)

However, because `buildPythonApplication` wraps the package, `argv[0]` is actually a bash script.

So that explains your error: it's the Python interpreter trying to parse a bash script.

I'm not 100% sure what the best solution is. I think ideally, we would output a Python script as the final binary. Does that preclude the use of `buildPythonApplication` though? Or maybe we can continue with `buildPythonApplication`, but wrap that in a plain `stdenv.mkDerivation` with some kind of inline Python script?
