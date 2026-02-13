From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 19:14:11 +0000
Message-ID: <484447.rc2805701947@nixpkgs.nixlore.dev>
In-Reply-To: <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2805701947
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "test/"
> +    # Subprocess tests spawn new processes where build_dir may not resolve
> +    "--deselect=test/test_database.py::test_database_close"
> +    "--deselect=test/test_database.py::test_database_context_manager"

Instead of passing it as a flag here you can put the names of the tests in `disabledTests` like so:

```nix
  disabledTests = [
    # AssertionError
    "test_rebuilds_index_when_mass_change_threshold_is_exceeded"
  ];
```
