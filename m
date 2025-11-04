From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Tue, 04 Nov 2025 17:27:16 +0000
Message-ID: <458510.c3487220610@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3487220610
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that in general, virtual environments aren't expected to restore `PATH` to the value that was set during their creation. For example, if I did
```sh
export PATH="/extra-custom-packages/bin:${PATH}"
/arbitrary-version-of/python -m venv --system-site-packages venv
```
then I wouldn't expect that running `source venv/bin/activate` in another shell would make `/extra-custom-packages/bin` available on the `PATH` again, only the `/arbitrary-version-of/python` itself.

It seems to me that what you are doing is just a special case of that nuance.

The "correct" way to do what you are attempting to do would be to do it in 3 steps:
```sh
# enter a nix shell where all of the nix-provided packages are available
nix-shell -p "python3.withPackages (ps: [ps.pytest])"
# (the remaining commands are ran iniside this subshell)

# create a python virtual environment
python -m venv --system-site-packages venv

# enter the created python virtual environment
source venv/bin/activate
```

Of course, reentering this `venv` at a later time won't automatically enter the nix shell, however this seems like expected behavior to me. If you want the things provided by the initial `nix-shell` invocation to be available, you just need to run the same `nix-shell` command again.
