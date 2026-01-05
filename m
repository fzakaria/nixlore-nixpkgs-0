From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Mon, 05 Jan 2026 14:23:36 +0000
Message-ID: <466747.rc2661682290@nixpkgs.nixlore.dev>
In-Reply-To: <466747.rc2661019478@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.rc2661019478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2661682290
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/package.nix b/pkgs/by-name/qb/qbit_manage/package.nix

Ah that's unfortunate. `qbit_manage` uses [bencodepy](https://pypi.org/project/bencodepy/) which is not available in nixpkgs, [bencode.py](https://pypi.org/project/bencode.py/) is, which is the one we're referencing here. So that warning is correct in that sense.

Couple options:
- Also package `bencodepy`
- Use `bencode.py` by patching `pyproject.toml`, thereby assuming that `bencode.py` is and drop-in replacement
- Submit an upstream PR to use `bencode.py`/another package
