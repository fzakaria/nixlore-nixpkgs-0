From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 22:41:49 +0000
Message-ID: <461884.c3537008944@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3537008944
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted to Nixpkgs at 2ca437b4796d049192eb30576a50fef139038c09 (immediately before f994b346a07dff60c9ab170c1f0028ed715e0274 / #442540) and can confirm that fixes this issue:
```
$ python -c "import sys; print(sys.executable, sys.prefix)"
/nix/store/xk2gk54rhg0iv7qwa10npdmcsicp33j2-python3-3.13.7-env/bin/python3.13 /nix/store/xk2gk54rhg0iv7qwa10npdmcsicp33j2-python3-3.13.7-env
```
