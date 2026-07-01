From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 22:27:20 +0000
Message-ID: <537167.rc3509381497@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3508207718@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3508207718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3509381497
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
> @@ -0,0 +1,61 @@
> [...]
> +    """
> +    with system_tempdir(Path("/tmp/long" + ("g" * MAX_TMPDIR_LENGTH))):
> +        tmpdir = make_tmpdir()
> +        tmp = Path(tmpdir.name)
> +
> +        assert tmp.exists()
> +        assert tmp.is_dir()
> +        assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH

Done!
