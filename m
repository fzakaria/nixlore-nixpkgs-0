From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 19:52:57 +0000
Message-ID: <461884.c3536825216@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536825216
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This commit](https://github.com/NixOS/nixpkgs/commit/f994b346a07dff60c9ab170c1f0028ed715e0274) likely introduced the problem, as it splits how venv creation works, the python executable does not get `NIX_PYTHONPREFIX` and `NIX_PYTHONPATH` any more. However the commit message is cryptic, and I cannot find the pull request that discusses this behavior. That commit was rather recent (oktober 3rd 2025) so it is possible I am the first person to find this regression from that change.

edit: found pull request https://github.com/NixOS/nixpkgs/pull/442540
