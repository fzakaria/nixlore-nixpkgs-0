From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Tue, 04 Nov 2025 18:24:58 +0000
Message-ID: <458510.c3487473742@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3487473742
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I understand that you proposed this as a convenience feature, however I still think that this kind of dark magic should be avoided.

1) Settings `PATH` is not the only thing done by `nix-shell`, so special casing only `PATH` seems weird.

2) As far as I can tell from your example, your proposed patch would only add the `PATH` of the `python3-*-env` derivation, so for example this:

    ```sh
    nix-shell \
        --packages \
            "gcc" \
            "python3.withPackages (ps: [ps.pytest])" \
        --command "python -m venv --system-site-packages venv"
    ```

    would result in a "magic" `venv/bin/activate` script that makes `pytest` available on `PATH`, but not `gcc`.

3) Adding this dark magic to "vanilla" `venv`s establishes an incorrect model / expectation for the users. Would you also patch `virtualenv` / `pipenv` / `uv venv` / `pipx` / etc to match your proposed behavior of vanilla `venv`?

---

> It seems to me the natural behavior we have access to system python's scripts if only we enable system-site-packages.

But in this case, these are not **system** python scripts. These scripts are from the temporary ephemeral nix shell.

System scripts would naturally be available for the same reason why they are on non-NixOS systems - because they are already in `PATH` when `venv/bin/activate` is sourced.
